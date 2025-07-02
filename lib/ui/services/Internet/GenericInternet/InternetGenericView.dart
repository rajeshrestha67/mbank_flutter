import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/Internet/GenericInternet/GenericInternetDetailsView/GenericInternetDetailsView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesResponse.dart';

import '../model/InternetPojo.dart';
import '../bloc/InternetBloc.dart';
import '../bloc/InternetEvent.dart';
import '../bloc/InternetState.dart';
import '../bloc/repository/InternetRepository.dart';

class InternetGenericView extends StatefulWidget {
  final Services service;
  const InternetGenericView({super.key, required this.service});

  @override
  State<InternetGenericView> createState() => _InternetGenericViewState();
}

class _InternetGenericViewState extends State<InternetGenericView> {

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<InternetRepository>(
              create: (context) => InternetRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<InternetBloc>(
                create: (context) => InternetBloc(
                  internetRepository: context.read<InternetRepository>(),
                ),
              ),
            ],
            child:  InternetGenericViews(service: widget.service),
          ),
        ),
      ),
    );
  }
}
class InternetGenericViews extends StatefulWidget {
  final Services service;
  const InternetGenericViews({super.key, required this.service});

  @override
  State<InternetGenericViews> createState() => _InternetGenericViewsState();
}

class _InternetGenericViewsState extends State<InternetGenericViews> {
  TextEditingController userNameController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final userNameKey = GlobalKey<FormFieldState>();
  bool userNameError = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is InternetGenericPackagesSuccessState<InternetGenericPackagesResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                final pojo = InternetPojo(
                  service: widget.service,
                  internetGenericPackagesDetails: response.details,
                  hashResponse: response.details?.hashMapedResponse,
                  userName: userNameController.text,
                  customerId: userNameController.text,
                );
                navigateToPage(context, GenericInternetDetailsView(internetGenericPojo: pojo,));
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
          context.read<InternetBloc>().add(FetchInternetPackagesEvent(
              username: userNameController.text,
              customerId: userNameController.text,
            serviceIdentifier: widget.service.uniqueIdentifier ?? "",)
          );
        }
      },
    );
  }
}
