import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceBloc.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceState.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/repository/InsuranceRepository.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsuranceGeneric/InsuranceGenericResponse.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsurancePojo.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/ui/InsuranceGenericView/InsuranceGenericDetailsView/InsuranceGenericDetailsView.dart';

class InsuranceGenericView extends StatelessWidget {
  final Services service;
  const InsuranceGenericView({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<InsuranceRepository>(
              create: (context) => InsuranceRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<InsuranceBloc>(
                create: (context) => InsuranceBloc(
                  insuranceRepository: context.read<InsuranceRepository>(),
                ),
              ),
            ],
            child:  InsuranceGenericViews(service: service),
          ),
        ),
      ),
    );
  }
}
class InsuranceGenericViews extends StatefulWidget {
  final Services service;
  const InsuranceGenericViews({super.key, required this.service});

  @override
  State<InsuranceGenericViews> createState() => _InsuranceGenericViewsState();
}

class _InsuranceGenericViewsState extends State<InsuranceGenericViews> {
  TextEditingController userNameController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final userNameKey = GlobalKey<FormFieldState>();
  bool userNameError = false;

  DateTime? selectDate;

  @override
  Widget build(BuildContext context) {
    return BlocListener<InsuranceBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is InsuranceGenericPolicySuccessState<InsuranceGenericResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                final pojo = InsurancePojo(
                  service: widget.service,
                  insuranceGenericDetails: response.details,
                  userName: userNameController.text,
                  dob: DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
                );
                navigateToPage(context, InsuranceGenericDetailsView(insurancePojo: pojo,));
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
          insuranceForm(),
        ],
      ),
    );
  }
  Widget insuranceForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        userNameField(),
        const SizedBox(height: halfPadding),
        dateSelectionView(),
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
  Widget dateSelectionView(){
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        dobDateSelector(),
      ],
    );
  }
  Widget dobDateSelector() {
    return GestureDetector(
      onTap: () async{
        DateTime currentDate = DateTime.now();
        DateTime? pickedDate = await context.selectDate(lastDate: currentDate);

        setState(() {
          selectDate = pickedDate;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Select Date", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfMargin),
          Row(
            children: [
              Image.asset(
                "assets/icons/ic_calendar.png",
                height: 15,
                width: 15,
                color: Palette.textColorBlack,
              ),
              const SizedBox(width: halfMargin),
              (selectDate == null)
                  ? Text("Select date", style: mediumTextStyle(Palette.textColor, true))
                  : Text(DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
                  style: mediumTextStyle(Palette.textColor, true)),
            ],
          )
        ],
      ),
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectDate == null) {
      Toastutils.showToast("Please select date");
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          context.read<InsuranceBloc>().add(FetchInsurancePolicyEvent(
            username: userNameController.text,
            dob:  DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
            serviceIdentifier: widget.service.uniqueIdentifier ?? "",)
          );
        }
      },
    );
  }
}
