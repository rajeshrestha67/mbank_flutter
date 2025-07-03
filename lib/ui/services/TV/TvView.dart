import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/constants/CategoryServiceConstants.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGeneralView/InternetGeneralDetailsView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackageResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetPojo.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/TvBloc.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/TvEvent.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/TvState.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/respository/TvRespository.dart';
import 'package:mbank_app_flutter/ui/services/TV/model/TvPojo.dart';

class TvView extends StatelessWidget {
  final Services service;
  final String serviceCategoryId;
  const TvView({super.key, required this.service, required this.serviceCategoryId});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<TvRepository>(
              create: (context) => TvRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<TvBloc>(
                create: (context) => TvBloc(
                  tvRepository: context.read<TvRepository>(),
                ),
              ),
            ],
            child:  TvViews(service: service,serviceCategoryId: serviceCategoryId,),
          ),
        ),
      ),
    );
  }
}
class TvViews extends StatefulWidget {
  final Services service;
  final String serviceCategoryId;
  const TvViews({super.key, required this.service, required this.serviceCategoryId});

  @override
  State<TvViews> createState() => _TvViewsState();
}

class _TvViewsState extends State<TvViews> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController customerIdController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final userNameKey = GlobalKey<FormFieldState>();
  bool userNameError = false;
  final customerIdKey = GlobalKey<FormFieldState>();
  bool customerError = false;

  bool isCustomerIdHide = true;

  @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      if (widget.service.uniqueIdentifier == CategoryServiceConstants.Sky_topup.name){
        isCustomerIdHide = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TvBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is TvDetailsSuccessState<InternetGeneralPackageResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                final pojo = InternetPojo(
                  service: widget.service,
                  internetGeneralPackagesDetails: response.details,
                  hashResponse: response.details?.hashMapedResponse,
                  userName: userNameController.text,
                  customerId: (!isCustomerIdHide) ? customerIdController.text : userNameController.text,
                  serviceCategoryId: widget.serviceCategoryId
                );
                navigateToPage(context, InternetGeneralDetailsView(internetPojo: pojo,));
              });
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: formView(),
    );
  }
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.service.service),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    color: context.surfaceColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: inputFormView(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          internetForm(),
        ],
      ),
    );
  }
  Widget internetForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        userNameField(),
        const SizedBox(height: halfPadding),
        if (!isCustomerIdHide)...[
          customerIdField(),
          const SizedBox(height: halfPadding),
        ],
        proceedBtn(),
      ],
    );
  }
  Widget userNameField() {
    return AppTextField(
      label: widget.service.labelName ?? "",
      keyboardType: TextInputType.text,
      controller: userNameController,
      maxLines: 1,
      hasError: userNameError,
      formFieldKey: userNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter ${widget.service.labelName ?? ""}";
        }
        return null;
      },
    );
  }
  Widget customerIdField() {
    return AppTextField(
      label: "Customer Id",
      keyboardType: TextInputType.text,
      controller: customerIdController,
      maxLines: 1,
      hasError: customerError,
      formFieldKey: customerIdKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Customer Id";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          context.read<TvBloc>().add(FetchTvDetailsEvent(
            username: userNameController.text,
            customerId: (!isCustomerIdHide) ? customerIdController.text : userNameController.text,
            serviceIdentifier: widget.service.uniqueIdentifier ?? "",)
          );
        }
      },
    );
  }
}
