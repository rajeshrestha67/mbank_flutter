import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanePaniBloc.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/Repository/KhanepaniRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/KuklPaymentView.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/KuklPojo.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklCounter/KuklCounterDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklInquiry/KuklInquiryResponse.dart';

class KuklInquiryView extends StatelessWidget {
  final Services services;
  const KuklInquiryView({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<KhanepaniRepository>(create: (context) => KhanepaniRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<KhanepaniBloc>(
                  create: (context) => KhanepaniBloc(
                    khanepaniRepository: context.read<KhanepaniRepository>(),
                  ),
                )
              ],
              child: KuklInquiryViews(
                services: services,
              ),
            )),
      ),
    );
  }
}
class KuklInquiryViews extends StatefulWidget {
  final Services services;
  const KuklInquiryViews({super.key, required this.services});

  @override
  State<KuklInquiryViews> createState() => _KuklInquiryViewsState();
}

class _KuklInquiryViewsState extends State<KuklInquiryViews> {
  TextEditingController customerCodeController = TextEditingController();

  bool customerCodeError = false;
  final formKey = GlobalKey<FormState>();
  final customerCodeKey = GlobalKey<FormFieldState>();

  KuklCounterDetails? counterDetails;
  String selectCustomerValue = "";
  List<String> customerTypeList = ["Customer Code","Customer Number"];
  bool isCustomerCodeSelected = false;
  String? customerType;

  @override
  Widget build(BuildContext context) {
    return BlocListener<KhanepaniBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is KuklInquiryApiSuccessState<KuklInquiryResponse>) {
            final response = state.data?.detail;
            if (response != null) {
              KuklPojo pojo = KuklPojo(
                service: widget.services,
                  kuklInquiryDetail: response,
                counter:counterDetails?.value ?? "",
                customerType: customerType,
                  customerInputCode: customerCodeController.text
              );
              navigateToPage(context, KuklPaymentView(kuklPojo: pojo,));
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
        CurvedToolBar(titleName: widget.services.service),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: SingleChildScrollView(child: inputFormView()),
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
        children: [
          const SizedBox(height: margin),
          selectCounterView(),
          const SizedBox(height: margin),
          customerTypeField(),
          if (isCustomerCodeSelected) ...[
          const SizedBox(height: margin),
          customerNumberField(),
          ],
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget selectCounterView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return BlocProvider(
                    create: (context) => GenericSearchListBloc<KuklCounterDetails>(
                      repository: GenericSearchListRepository(
                        networkService: NetworkService(),
                        fromJson: (json) => KuklCounterDetails.fromJson(json),
                      ), // Provide your repository here
                    )..add(KuklCounterFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<KuklCounterDetails>(
                      onItemSelected: (item) {
                        selectCounterDetailsResult(item);
                      },
                      listType: context.localizations.selectCounter,
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(title: counterDetails?.name ?? context.localizations.selectCounter),
        ),
      ],
    );
  }

  void selectCounterDetailsResult(KuklCounterDetails counterDetail) {
    setState(() {
      this.counterDetails = counterDetail;
    });
  }
  Widget customerTypeField() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Palette.borderColor,
        ),
        borderRadius: BorderRadius.circular(textFieldRadius),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          value: selectCustomerValue.isNotEmpty ? selectCustomerValue : null,
          isExpanded: true,
          hint: Text("Select Customer Type", style: regularTextStyle(Palette.hintTextColor, false)),
          items: customerTypeList.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: regularTextStyle(Palette.black, true),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectCustomerValue = newValue ?? "";
              isCustomerCodeSelected = true;
            });
          },
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(
              color: Palette.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          iconStyleData: const IconStyleData(iconEnabledColor: Colors.black),
          style: regularTextStyle(Palette.textColor, false),
        ),
      ),
    );
  }
  Widget customerNumberField() {
    return AppTextField(
      label: "Customer Code",
      keyboardType: TextInputType.text,
      controller: customerCodeController,
      maxLines: 1,
      hasError: customerCodeError,
      formFieldKey: customerCodeKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Customer Code";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (counterDetails == null) {
      Toastutils.showToast("Please ${context.localizations.selectCounter}");
      return false;
    }
    if (selectCustomerValue == "") {
      Toastutils.showToast("Please Select Customer Type");
      return false;
    }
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
          final addNewHashMap = <String, String>{};
          if (selectCustomerValue == "Customer Code") {
            addNewHashMap["customercode"] = customerCodeController.text;
            customerType = "customercode";
          } else {
            addNewHashMap["customerno"] = customerCodeController.text;
            customerType = "customerno";
          }
          addNewHashMap["counter"] = counterDetails?.value ?? "";
          KuklPojo pojo = KuklPojo(
            hashResponse: addNewHashMap
          );
          context.read<KhanepaniBloc>().add(KuklInquiryEventRequest(kuklPojo: pojo));
        }
      },
      // ),
    );
  }
}

