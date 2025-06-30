import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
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
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/TrafficPaymentView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficBloc.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficEvent.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/repository/TrafficRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/GovernmentProvince/GovernmentProvinceDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDetails/TrafficBillDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDetails/TrafficBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDistrict/TrafficDistrictDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficFiscalYear/TrafficFiscalYearDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficFiscalYear/TrafficFiscalYearResponse.dart';

import 'model/TrafficPaymentPojo.dart';

class TrafficView extends StatefulWidget {
  final Services service;
  const TrafficView({super.key, required this.service});

  @override
  State<TrafficView> createState() => _TrafficViewState();
}

class _TrafficViewState extends State<TrafficView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<TrafficRepository>(
              create: (context) => TrafficRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<TrafficBloc>(
                create: (context) => TrafficBloc(
                  trafficRepository: context.read<TrafficRepository>(),
                )..add(FetchTrafficFiscalYearEvent(serviceIdentifier: widget.service.uniqueIdentifier ?? "")),
              ),
            ],
            child:  TrafficViews(service: widget.service),
          ),
        ),
      ),
    );
  }
}
class TrafficViews extends StatefulWidget {
  final Services service;
  const TrafficViews({super.key, required this.service});

  @override
  State<TrafficViews> createState() => _TrafficViewsState();
}

class _TrafficViewsState extends State<TrafficViews> {
  TextEditingController chitNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final chitNumberKey = GlobalKey<FormFieldState>();
  bool chitNumberError = false;
  GovernmentProvinceDetails? selectedGovernmentProvinceDetails;
  TrafficDistrictDetails? selectedTrafficDistrictDetails;
  String provinceCode = "";
  bool isDistrict = false;
  String districtId = "";
  String selectFiscalValue = "";
  List<TrafficFiscalYearDetails> fiscalYearList = [];
  TrafficFiscalYearDetails? selectedTrafficFiscalYear;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrafficBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is TrafficFiscalYearSuccessState<TrafficFiscalYearResponse>) {
            final response = state.data;
            if (response != null) {
              setState(() {
                fiscalYearList = response.details ?? [];
              });
            }
          }else if (state is TrafficDetailsSuccessState<TrafficBillResponse>){
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                final pojo = TrafficPaymentPojo(
                    service: widget.service,
                    fiscalYearValue: selectedTrafficFiscalYear?.value ?? "",
                    fiscalYear: selectedTrafficFiscalYear?.display ?? "",
                    province: provinceCode,
                    district: districtId,
                    chitNumber: chitNumberController.text,
                    hashResponse: response.details?.hashMapResponse,
                    trafficBillDetails: response.details);
                navigateToPage(context, TrafficPaymentView(trafficPaymentPojo: pojo));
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
          trafficForm(),
        ],
      ),
    );
  }
  Widget trafficForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        provinceField(),
        const SizedBox(height: halfPadding),
        if (isDistrict) ...[
          districtField(),
          const SizedBox(height: halfPadding),
        ],
        fiscalField(),
        const SizedBox(height: halfPadding),
        chitNumberField(),
        const SizedBox(height: halfPadding),
        proceedBtn(),
      ],
    );
  }
  Widget provinceField() {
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
                    create: (context) => GenericSearchListBloc<GovernmentProvinceDetails>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => GovernmentProvinceDetails.fromJson(json)
                      ), // Provide your repository here
                    )..add(GovernmentProvinceListFetchEvent(serviceIdentifier: widget.service.uniqueIdentifier)), // Triggaer the initil fetch event
                    child: GenericSearchListView<GovernmentProvinceDetails>(
                      onItemSelected: (item) {
                        selectProvinceDetailsResult(item);
                      },
                      listType: "Select Province",
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedGovernmentProvinceDetails?.name ?? "Province"),
        ),
      ],
    );
  }
  void selectProvinceDetailsResult(GovernmentProvinceDetails details) {
    setState(() {
      selectedGovernmentProvinceDetails = details;
      provinceCode = details.code ?? "";
      if (details.isDistrict == false){
        districtId = details.code ?? "";
        selectedTrafficDistrictDetails = null;
      }
      isDistrict = details.isDistrict ?? false;
    });
  }
  Widget districtField() {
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
                    create: (context) => GenericSearchListBloc<TrafficDistrictDetails>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => TrafficDistrictDetails.fromJson(json)
                      ), // Provide your repository here
                    )..add(TrafficDistrictListFetchEvent(provinceId: provinceCode)), // Triggaer the initil fetch event
                    child: GenericSearchListView<TrafficDistrictDetails>(
                      onItemSelected: (item) {
                        selectDistrictDetailsResult(item);
                      },
                      listType: "Select District",
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedTrafficDistrictDetails?.display ?? "District"),
        ),
      ],
    );
  }
  void selectDistrictDetailsResult(TrafficDistrictDetails details) {
    setState(() {
      selectedTrafficDistrictDetails = details;
        districtId = details.value ?? "";
    });
  }

  Widget fiscalField() {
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
          value: selectFiscalValue.isNotEmpty ? selectFiscalValue : null,
          isExpanded: true,
          hint: Text("Fiscal Year", style: regularTextStyle(Palette.hintTextColor, false)),
          items: fiscalYearList.map((item) {
            return DropdownMenuItem<String>(
              value: item.value,
              child: Text(
                item.display ?? "",
                style: regularTextStyle(Palette.black, true),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              selectFiscalValue = newValue ?? "";
              selectedTrafficFiscalYear = fiscalYearList.firstWhere(
                    (item) => item.value == newValue,
                orElse: () => TrafficFiscalYearDetails(display: '', value: ''),
              );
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

  Widget chitNumberField() {
    return AppTextField(
      label: "Chit Number",
      keyboardType: TextInputType.text,
      controller: chitNumberController,
      maxLines: 1,
      hasError: chitNumberError,
      formFieldKey: chitNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Chit Number";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (selectedGovernmentProvinceDetails == null) {
      Toastutils.showToast("Please select Province");
      return false;
    }
    if (isDistrict == true) {
      if (selectedTrafficDistrictDetails == null) {
        Toastutils.showToast("Please select District");
        return false;
      }
    }
    if (selectFiscalValue == "") {
      Toastutils.showToast("Please select Fiscal Year");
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
          context.read<TrafficBloc>().add(FetchTrafficDetailsEvent(
              chitNumber: chitNumberController.text,
              serviceIdentifier: widget.service.uniqueIdentifier ?? "",
              fiscalYear: selectedTrafficFiscalYear?.display ?? "",
              fiscalYearValue: selectedTrafficFiscalYear?.value ?? "",
              provinceId: provinceCode,
              districtId: districtId));
        }
      },
    );
  }
}

