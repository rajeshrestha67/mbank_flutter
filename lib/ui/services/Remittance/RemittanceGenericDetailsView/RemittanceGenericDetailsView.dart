import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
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
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericIDTypeRespose.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericOccupationResponse.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceReceiveRemit/RemittanceReceiveRemitGeneric/RemittanceReceiveRemitInfoDetails.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServices.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceGenericDetailsView/GenericRemittanceSearchListView/GenericRemittanceSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceBloc.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceState.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/Repository/RemittanceRepository.dart';
import 'package:mbank_app_flutter/ui/services/ReuseModels/GetDistrictModel/DistrictDetails.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class RemittanceGenericDetailsView extends StatefulWidget {
  final RemittanceReceiveRemitInfoDetails? remittanceInfo;
  final RemittanceServices remitServices;
  const RemittanceGenericDetailsView({super.key, required this.remittanceInfo, required this.remitServices});

  @override
  State<RemittanceGenericDetailsView> createState() => _RemittanceGenericDetailsViewState();
}

class _RemittanceGenericDetailsViewState extends State<RemittanceGenericDetailsView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<RemittanceRepository>(create: (context) => RemittanceRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<RemittanceBloc>(
                  create: (context) => RemittanceBloc(
                    remittanceRepository: context.read<RemittanceRepository>(),
                  ),
                )
              ],
              child:  RemittanceGenericDetailsViews(remittanceInfo: widget.remittanceInfo, remitServices: widget.remitServices,),
            )
        ),
      ),
    );
  }
}
class RemittanceGenericDetailsViews extends StatefulWidget {
  final RemittanceReceiveRemitInfoDetails? remittanceInfo;
  final RemittanceServices remitServices;
  const RemittanceGenericDetailsViews({super.key, required this.remittanceInfo, required this.remitServices});

  @override
  State<RemittanceGenericDetailsViews> createState() => _RemittanceGenericDetailsViewsState();
}

class _RemittanceGenericDetailsViewsState extends State<RemittanceGenericDetailsViews> {
  TextEditingController benificiaryIdTypeController = TextEditingController();
  TextEditingController benificiaryIdNumberController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController wardNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController OccupationController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  late AppLocalizations localizations;
  late AccountDetail selectedAccount;

  final formKey = GlobalKey<FormState>();

  bool selectedAccountError = false;

  final benificiaryIdTypeKey = GlobalKey<FormFieldState>();
  bool benificiaryIdTypeError = false;
  final benificiaryIdNumberKey = GlobalKey<FormFieldState>();
  bool benificiaryIdNumberError = false;
  final mobileNumberKey = GlobalKey<FormFieldState>();
  bool mobileNumberError = false;
  final wardNoKey = GlobalKey<FormFieldState>();
  bool wardNoError = false;
  final addressKey = GlobalKey<FormFieldState>();
  bool addressError = false;
  final remarksKey = GlobalKey<FormFieldState>();
  bool remarksError = false;

  String idType = "";
  String occupation = "";
  DateTime? selectDate;
  DistrictDetails? selectedDistrictList;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<RemittanceBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is GenericRemittanceIdTypeApiSuccessState<RemittanceGenericIdTypeRespose>) {
            final response = state.data;
            if (response != null) {
              navigateToPage(context, GenericRemittanceSearchListView(
                detailsList: response.details ?? [],
                stringDetailResultOnTap: (name) {
                  setState(() {
                    idType = name;
                  });
                }, titleName: "Select Id Description",
              ));
            }
          }
          if (state is GenericRemittanceOccupationApiSuccessState<RemittanceGenericOccupationResponse>) {
            final response = state.data;
            if (response != null) {
              navigateToPage(context, GenericRemittanceSearchListView(
                detailsList: response.details ?? [],
                stringDetailResultOnTap: (name) {
                  setState(() {
                    occupation = name;
                  });
                }, titleName: 'Select Occupation',
              ));
            }
          }
          if (state is GenericRemittancePaymentApiSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null) {
              successfullView(response);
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
        CurvedToolBar(titleName: "${widget.remitServices.service} Details"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: inputFormView(),
                ),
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
          AccountSpinnerView(
            onAccountSelected: (AccountDetail accountDetails) {
              //setState(() {
              selectedAccount = accountDetails;
              selectedAccountError = false;
              //});
            },
          ),
          const SizedBox(height: smallPadding),
          remitInfoView(),
          const SizedBox(height: smallPadding),
          DottedDivider(),
          const SizedBox(height: smallPadding),
          GestureDetector(
            onTap: (){
              context.read<RemittanceBloc>().add(GenericRemittanceIdTypeRequest());
            },
            child: AppSpinner(
                title: idType == "" ? "Benificiary Id Type" : idType),
          ),
          const SizedBox(height: smallPadding),
          BenificiaryIdNumberField(),
          const SizedBox(height: smallPadding),
          DateSelector(),
          const SizedBox(height: smallPadding),
          mobileNumberField(),
          const SizedBox(height: smallPadding),
          wardNoField(),
          const SizedBox(height: smallPadding),
          addressField(),
          const SizedBox(height: smallPadding),
          selectDistrict(),
          const SizedBox(height: smallPadding),
          GestureDetector(
            onTap: (){
              context.read<RemittanceBloc>().add(GenericRemittanceOccupationRequest());
            },
            child: AppSpinner(
                title: occupation == "" ? "Occupation" : occupation),
          ),
          const SizedBox(height: smallPadding),
          remarksField(),
          const SizedBox(height: smallPadding),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget remitInfoView(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "${widget.remitServices.labelName} :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              widget.remittanceInfo?.refno ?? "",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Amount :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              "${widget.remittanceInfo?.payoutcurrency ?? ""}. ${widget.remittanceInfo?.payoutamt ?? ""}",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sender's Details",
              style: semiMediumTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            DottedDivider()
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Full Name :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              widget.remittanceInfo?.sendername ?? "",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Mobile No. :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              widget.remittanceInfo?.sendermobile ?? "",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Address :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              "${widget.remittanceInfo?.senderaddress ?? ""} ${widget.remittanceInfo?.sendercity ?? ""} ${widget.remittanceInfo?.sendercountry ?? ""}",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Receiver's Details",
              style: semiMediumTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            DottedDivider()
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Full Name :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              widget.remittanceInfo?.receivername ?? "",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Mobile No. :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              widget.remittanceInfo?.receivermobile ?? "",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
        const SizedBox(height: smallPadding),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Address :",
              style: regularTextStyle(Palette.black, false),
              textAlign: TextAlign.left,
            ),
            Text(
              "${widget.remittanceInfo?.receiveraddress ?? ""} ${widget.remittanceInfo?.receivercity ?? ""} ${widget.remittanceInfo?.receivercountry ?? ""}",
              style: regularTextStyle(Palette.black, true),
              textAlign: TextAlign.right,
            )
          ],
        ),
      ],
    );
  }

  Widget BenificiaryIdNumberField() {
    return AppTextField(
      label: "Benificiary Id Number",
      keyboardType: TextInputType.text,
      controller: benificiaryIdNumberController,
      maxLines: 1,
      hasError: benificiaryIdNumberError,
      formFieldKey: benificiaryIdNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Benificiary Id Number";
        }
        return null;
      },
    );
  }
  Widget DateSelector() {
    return GestureDetector(
      onTap: () async{
        DateTime currentDate = DateTime.now();
        DateTime? pickedDate = await context.selectDate(lastDate: currentDate);

        setState(() {
          selectDate = pickedDate;
        });
      },
      child: Container(
        padding: EdgeInsets.all(smallPadding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Palette.grey,
            width: 1
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Date Of Birth", style: smallTextStyle(Palette.textColor)),
            const SizedBox(height: extraSmallMargin),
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
                    ? Text("Select Date Of Birth", style: regularTextStyle(Palette.textColor, false))
                    : Text(DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
                    style: regularTextStyle(Palette.textColor, false)),
              ],
            )
          ],
        ),
      ),
    );
  }
  Widget mobileNumberField() {
    return AppTextField(
      label: "Mobile Number",
      keyboardType: TextInputType.number,
      controller: mobileNumberController,
      maxLines: 1,
      hasError: mobileNumberError,
      formFieldKey: mobileNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Mobile Number";
        }
        return null;
      },
      inputFormatters: [
        LengthLimitingTextInputFormatter(10), // Limit input to 10 digits
        FilteringTextInputFormatter.digitsOnly, // Allow only digits
      ],
    );
  }
  Widget wardNoField() {
    return AppTextField(
      label: "Ward No.",
      keyboardType: TextInputType.text,
      controller: wardNoController,
      maxLines: 1,
      hasError: wardNoError,
      formFieldKey: wardNoKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Ward No.";
        }
        return null;
      },
    );
  }
  Widget addressField() {
    return AppTextField(
      label: "Address",
      keyboardType: TextInputType.text,
      controller: addressController,
      maxLines: 1,
      hasError: addressError,
      formFieldKey: addressKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Address";
        }
        return null;
      },
    );
  }
  Widget selectDistrict() {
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
                    create: (context) => GenericSearchListBloc<DistrictDetails>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => DistrictDetails.fromJson(json)
                      ), // Provide your repository here
                    )..add(DistrictListFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<DistrictDetails>(
                      onItemSelected: (item) {
                        selectDistrictDetailsResult(item);
                      },
                      listType: context.localizations.selectDistrict,
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedDistrictList?.name ?? context.localizations.selectDistrict),
        ),
      ],
    );
  }
  void selectDistrictDetailsResult(DistrictDetails details) {
    setState(() {
      this.selectedDistrictList = details;
    });
  }

  Widget remarksField() {
    return AppTextField(
      label: "Remarks",
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 2,
      hasError: remarksError,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Remarks";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (idType == ""){
      Toastutils.showToast("Please select id type");
      return false;
    }
    if (occupation == ""){
      Toastutils.showToast("Please select occupation");
      return false;
    }
    if (selectDate == null) {
      Toastutils.showToast("Please select birth of date");
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: "Receive Payment",
      onPressed: () async {
        if (validateData()) {
          navigateToPage(context, PaymentAuthenticationView(mPinResult:mPinAuthenticated));
        }
      },
    );
  }
  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      context.read<RemittanceBloc>().add(GenericRemittancePaymentRequest(
          mPin: mPin,
          payoutAccountNumber: selectedAccount.accountNumber ?? "",
          receiverName: widget.remittanceInfo?.receivername ?? "",
          senderName: widget.remittanceInfo?.sendername ?? "",
          amount: widget.remittanceInfo?.payoutamt ?? "",
          agentSessionId: widget.remittanceInfo?.agentsessionid ?? "",
          payTokenId: widget.remittanceInfo?.paytokenid ?? "",
          refNo: widget.remittanceInfo?.refno ?? "",
          beneficiaryIDType: idType,
          beneficiaryIDNumber: benificiaryIdNumberController.text,
          beneficiaryMobileNo: mobileNumberController.text,
          wardNo: wardNoController.text,
          address: addressController.text,
          district: selectedDistrictList?.name ?? "",
          beneficiaryOccupation: occupation,
          beneficiaryDOB: DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
          remarks: remarksController.text,
          uniqueIdentifier: widget.remitServices.uniqueIdentifier ?? ""
      ));
    }
  }
  void successfullView(DefaultResponse responseData){
    String message = responseData.message ?? "";
    String transId = responseData.details_TransactionIdentifier ?? "";
    Map<String, String> data = {
      'Transaction Id': transId,
      'Service Name': "${widget.remitServices.service}",
      '${widget.remitServices.labelName}': widget.remittanceInfo?.refno ?? "",
      'Sender Name': "${widget.remittanceInfo?.sendername ?? ""}",
      'Sender Mobile Number': "${widget.remittanceInfo?.sendermobile ?? ""}",
      'Receiver Name':"${widget.remittanceInfo?.receivername ?? ""}",
      'Receiver Mobile Number': mobileNumberController.text,
      'Amount': "${widget.remittanceInfo?.payoutcurrency}. ${widget.remittanceInfo?.payoutamt}",
      'Remarks': remarksController.text.toString()
    };
    navigateToPage(context, TransactionSuccessView(
      data: data,
      transactionId: transId,
      message: message,
    ));
  }
}

