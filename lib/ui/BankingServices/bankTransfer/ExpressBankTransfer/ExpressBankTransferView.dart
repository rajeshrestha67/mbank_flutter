import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/AccountLimitViewDialog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferBankList/ExpressBankTransferBankListView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferLoadOptionalAmountItemView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressNpsValidationDTORequestPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/npsValidation/NpsValidationResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/repository/ExpressBankTransferRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/repository/BankRepository.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/ContactPickerService/ContactPickerService.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class ExpressBankTransferView extends StatefulWidget {
  final String titleName;
  const ExpressBankTransferView({super.key, required this.titleName});

  @override
  State<ExpressBankTransferView> createState() => _ExpressBankTransferViewState();
}

class _ExpressBankTransferViewState extends State<ExpressBankTransferView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
        body: SafeArea(
            child: MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => ExpressBankTransferRepository()),
        RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
        RepositoryProvider<BankRepository>(create: (context) => BankRepository()),
        RepositoryProvider(create: (context) => AmountLimitRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ExpressBankTransferBloc>(
              create: (context) =>
                  ExpressBankTransferBloc(expressBankTransferRepository: context.read<ExpressBankTransferRepository>())),
          BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())),
          BlocProvider<BankBloc>(create: (context) => BankBloc(repository: context.read<BankRepository>())),
          BlocProvider<AmountLimitBloc>(create: (context) => AmountLimitBloc(amountLimitRepository: context.read<AmountLimitRepository>())),
        ],
        child: ExpressBankTransferViews(titleName: widget.titleName,),
      ),
    )));
  }
}
class ExpressBankTransferViews extends StatefulWidget {
  final String titleName;
  const ExpressBankTransferViews({super.key, required this.titleName});

  @override
  State<ExpressBankTransferViews> createState() => _ExpressBankTransferViewsState();
}

class _ExpressBankTransferViewsState extends State<ExpressBankTransferViews> {
  TextEditingController receiversAccountNumController = TextEditingController();
  TextEditingController receiversAccountHolderNameController = TextEditingController();
  TextEditingController receiversMobileNumController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  final String TAG = "NPSBankTransferView";
  List<ExpressNpsAmountType> amountOptionList = [];

  final formKey = GlobalKey<FormState>();

  bool receiversAccountNumError = false;
  final receiversAccountNumKey = GlobalKey<FormFieldState>();
  bool receiversAccountHolderNameError = false;
  final receiversAccountHolderNameKey = GlobalKey<FormFieldState>();
  bool receiversMobileNumError = false;
  final receiversMobileNumKey = GlobalKey<FormFieldState>();
  bool amountError = false;
  final amountKey = GlobalKey<FormFieldState>();
  bool remarkError = false;
  final remarkKey = GlobalKey<FormFieldState>();

  late LimitResponseDetail limitResponseDetail;
  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;
  ExpressBankTrasnsferBankListDetails? selectedBankDetails;
  bool isMobileReceiverSelected = true;
  String receiversAccountNumber = "";
  String isMobile = "Y";
  double selectedAmount = 0;
  bool isAmountDissmissBtnHide = true;
  String? otp;
  String? charge;

  @override
  void initState() {
    super.initState();
    loadAmountList();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        npsValidation(),
        customerDetailBlocListener(),
        npsOtpCheckBlocListener(),
        amountLimitInfoBlocListener()
      ],
      child: formView(),
    );
  }
  /// Bloc Listeners
  BlocListener npsValidation() {
    return BlocListener<ExpressBankTransferBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is ExpressBankTransferValidationApiSuccessState) {
              final responseData = state.data;
              if (responseData != null) {
                setState(() {
                  final response = responseData as NpsValidationResponse;
                  charge = response.details?.charge?.chargeAmount.toString();
                });
                showConfirmView(responseData);
              }
            }else if (state is ExpressBankTransferPaymentApiSuccessState){
              final responseData = state.data;
              if (responseData != null) {
                navigateToSuccessView(responseData);
              }
            }
            break;
          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
    );
  }
  BlocListener customerDetailBlocListener() {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.completed:
          /**
              fetch customer details from db
           */
            if (state is FetchCustomerDetailFromDbSuccessState) {
              customerDetails = state.data;
              AppLog.i(TAG, "customer details from db: ${jsonEncode(customerDetails)}");
            }

            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
    );
  }
  BlocListener npsOtpCheckBlocListener() {
    return BlocListener<BankBloc, GlobalApiResponseState>(listener: (context, state) {
      switch (state.status) {
        case GlobalApiStatus.loading:
          LoadingDialog.show(context, key: UniqueKey());
          break;
        case GlobalApiStatus.completed:
          if (state is CheckOtpSuccessState) {
            LoadingDialog.hide(context);
            OtpRequestResponse otpCheckResponse = state.data;
            if (otpCheckResponse.detail?.otpRequired == true) {
              navigateToVerificationView();
            } else {
              proceedToAuthorization();
            }
          }
          break;

        case GlobalApiStatus.error:
          LoadingDialog.hide(context);
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
          break;

        default:
          LoadingDialog.hide(context);
      }
    });
  }
  BlocListener amountLimitInfoBlocListener(){
    return BlocListener<AmountLimitBloc, GlobalApiResponseState>(
        listener: (context, state) {
          if (state.status == GlobalApiStatus.loading) {
          } else if (state.status == GlobalApiStatus.completed) {
            if (state is AmountLimitSuccessState){
              if (state.data != null) {
                showLimitDialog(context, state.data);
              }
            }
          } else if (state.status == GlobalApiStatus.error) {
            DialogManager.showErrorDialog(
                title: "Error", description: "InValid data");
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
          } else {}
        }
    );
  }
/// Form Main View
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.titleName),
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
                      padding: const EdgeInsets.all(halfPadding),
                      child: DefaultTabController(
                          length: 2,
                          child: tabBarView()),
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
  ///Segmented View
  Widget tabBarView() {
    return Column(
      children: [
        Container(
          // height: 60,
          padding:  EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: TabBar(
            onTap: (index){
              if (index == 0){
                updateReceiverView(isMobileReceiver: true);
              }else{
                updateReceiverView(isMobileReceiver: false);
              }
            },
            indicator: BoxDecoration(
              color: Palette.primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(12.0)),
            ),
            labelStyle: regularTextStyle(Colors.white, false),
            unselectedLabelStyle: regularTextStyle(Colors.white, false),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerHeight: 0,
            tabs: const [
              Tab(text: "Using Recipient's \n Mobile Number",height: 45,),
              Tab(text: "Using Recipient's \n Account Number", height: 45,),
            ],
          ),
        ),
        const SizedBox(height: 8.0),
        SingleChildScrollView(
          child: fieldView(),
        ),
      ],
    );
  }
  void updateReceiverView({required bool isMobileReceiver}) {
    setState(() {
      isMobileReceiverSelected = isMobileReceiver;
      selectedBankDetails = null;
      receiversAccountNumController.clear();
      receiversAccountHolderNameController.clear();
      receiversMobileNumController.clear();
      amountController.clear();
      remarkController.clear();
      isMobile = isMobileReceiver ? "Y" : "N";
      selectedAmount = 0;
      isAmountDissmissBtnHide = true;
    });
  }
///Form TextField views
  Widget fieldView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
          selectedAccount = accountDetails;
        }),
          const SizedBox(height: smallPadding),
          selectBankView(),
          const SizedBox(height: smallPadding),
          receiversAccNameField(),
          if (!isMobileReceiverSelected) ...[
            const SizedBox(height: smallPadding),
            receiversAccNumberField(),
            const SizedBox(height: smallPadding),
          ],
          if (isMobileReceiverSelected) ...[
            const SizedBox(height: smallPadding),
            Row(
              children: [
                Expanded(child: receiversMobileNumField()),
                const SizedBox(width: margin),
                GestureDetector(
                  onTap: () async {
                    final ContactPickerService contactPickerService = ContactPickerService(localizations: context.localizations);
                    final selectedNumber = await contactPickerService.pickContact();
                    if (!mounted) return;
                    if (selectedNumber != null) {
                      onNumberSelected(selectedNumber);
                    } else {
                      Toastutils.showToast(context.localizations.nophonenumberavailable);
                    }
                  },
                  child: Container(
                    height: 48,
                    width: 45,
                    decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(8))),
                    child: Center(
                      child: Image.asset(
                        'assets/icons/ic_new_phonebook.png',
                        fit: BoxFit.fill,
                        width: 28,
                        height: 28,
                        color: Palette.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: smallPadding),
          ],
          Stack(
            children: [
              Row(
                children: [
                  Expanded(child: amountField()),
                  SizedBox(width: smallPadding,),
                  amountLimitInfo()
                ],
              ),
              
              !isAmountDissmissBtnHide ?
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(top: 14,right: 60),
                  child: GestureDetector(
                    onTap: (){
                      setState(() {
                        selectedAmount = 0;
                        amountController.clear();
                        isAmountDissmissBtnHide = true;
                      });
                    },
                    child: Icon(
                      Icons.close,
                      color: Palette.black,
                      size: 18,
                    ),
                  ),
                ),
              ) : SizedBox.shrink(),
            ],
          ),
          const SizedBox(height: smallPadding),
          loadOptionalAmount(),
          const SizedBox(height: smallPadding),
          remarksField(),
          const SizedBox(height: smallPadding),
          proceedValidationBtn(),
        ],
      ),
    );
  }
  void onNumberSelected(String selectedNumber) {
    setState(() {
      this.receiversMobileNumController.text = selectedNumber;
    });
  }
  /// Widgets
  Widget selectBankView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return ExpressBankTransferBankListView(
                bankListDidClicked: bankDetailsResult, isMobileReceiver: isMobileReceiverSelected,
              );
            }));
          },
          child: AppSpinner(title: selectedBankDetails?.institutionName ?? context.localizations.selectBank),
        ),
      ],
    );
  }

  void bankDetailsResult(ExpressBankTrasnsferBankListDetails bankDetails) {
    setState(() {
      this.selectedBankDetails = bankDetails;
    });
  }
  Widget receiversAccNameField() {
    return AppTextField(
      label:"Receivers Account Holder Name",
      keyboardType: TextInputType.text,
      controller: receiversAccountHolderNameController,
      maxLines: 1,
      hasError: receiversAccountHolderNameError,
      formFieldKey: receiversAccountHolderNameKey,
      onChanged: (value) {},
      validator: (value) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Account Holder Name";
          }
        return null;
      },
    );
  }
  Widget receiversAccNumberField() {
    return AppTextField(
      label:"Receivers Account Number",
      keyboardType: TextInputType.text,
      controller: receiversAccountNumController,
      maxLines: 1,
      hasError: receiversAccountNumError,
      formFieldKey: receiversAccountNumKey,
      onChanged: (value) {},
      validator: (value) {
        if (!isMobileReceiverSelected) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Account Number";
          }
        }
        return null;
      },
    );
  }
  Widget receiversMobileNumField() {
    return AppTextField(
      label:"Receivers Mobile Number",
      keyboardType: TextInputType.text,
      controller: receiversMobileNumController,
      maxLines: 1,
      hasError: receiversMobileNumError,
      formFieldKey: receiversMobileNumKey,
      onChanged: (value) {},
      validator: (value) {
        if (isMobileReceiverSelected) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Mobile Number";
          }
        }
        return null;
      },
    );
  }
  Widget amountField() {
    return AppTextField(
      label:"Amount",
      keyboardType: TextInputType.number,
      controller: amountController,
      maxLines: 1,
      hasError: amountError,
      formFieldKey: amountKey,
      onChanged: (value) {
        setState(() {
          if (value == ""){
            isAmountDissmissBtnHide = true;
            selectedAmount = 0;
          }else{
            isAmountDissmissBtnHide = false;
            selectedAmount = value;
          }
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Amount";
        }
        return null;
      },
    );
  }
  Widget remarksField() {
    return AppTextField(
      label:"Remarks",
      keyboardType: TextInputType.text,
      controller: remarkController,
      maxLines: 1,
      hasError: remarkError,
      formFieldKey: remarkKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter remarks";
        }
        return null;
      },
    );
  }
  /// amount Limit Info view
  Widget amountLimitInfo() {
    return GestureDetector(
      onTap: () {
        context.read<AmountLimitBloc>().add(
          AmountLimitRequest(ProfileTypes.BankTransferProfile,
              selectedAccount.accountNumber!),
        );
      },
      child: const Icon(
        Icons.info_outline_rounded,
        size: 30,
        // color: Palette.black,
      ),
    );
  }
  void showLimitDialog(BuildContext context, LimitResponse data) {
    limitResponseDetail = data.detail!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AccountLimitViewDialog(limitResponseDetail: limitResponseDetail);
      },
    );
  }
  /// Grid Amount List
  void loadAmountList() {
    final amtList0 = ExpressNpsAmountType(amount:100,id: 0);
    final amtList1 = ExpressNpsAmountType(amount:200,id: 1);
    final amtList2 = ExpressNpsAmountType(amount:500,id: 2);
    final amtList3 = ExpressNpsAmountType(amount:1000,id: 3);
    final amtList4 = ExpressNpsAmountType(amount:2000,id: 4);
    final amtList5 = ExpressNpsAmountType(amount:5000,id: 5);
    amountOptionList = [amtList0,amtList1,amtList2,amtList3,amtList4,amtList5];
  }
  Widget loadOptionalAmount() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        itemCount: amountOptionList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                final amt  = amountOptionList[index].amount;
                selectedAmount += amt ?? 0;
                amountController.text = selectedAmount.toString();
                isAmountDissmissBtnHide = false;
                amountKey.currentState?.validate();
              });
            },
            child: ExpressBankTransferLoadOptionalAmountItemView(npsAmountType: amountOptionList[index]),
          );
        },
      ),
    );
  }
/// Text field validations
  bool validateData() {
    if (selectedBankDetails == null) {
      Toastutils.showToast("Please select bank");
      return false;
    }
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  /// validation api
  Widget proceedValidationBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          receiversAccountNumber = isMobileReceiverSelected ? receiversMobileNumController.text : receiversAccountNumController
              .text;
          final validationRequest = ExpressNpsValidationDTORequestPojo(
            accountNumber: receiversAccountNumber,
            accountName: receiversAccountHolderNameController.text,
            bankCode: selectedBankDetails?.instrumentCode ?? "",
            isMobile: isMobile,
            amount: amountController.text,
          );
          print(validationRequest.toJson());
          context.read<ExpressBankTransferBloc>().add(RequestExpressNpsValidations(npsValidationDTORequestPojo:
          validationRequest));
        }
      },
    );
  }
  ///Confirmation View
  void showConfirmView(NpsValidationResponse validationResponse) {
    Map<String, String> data = {
      "From Account": selectedAccount.mainCode ?? "",
      "Receiver Name": receiversAccountHolderNameController.text,
      isMobileReceiverSelected ? "Receiver's Mobile Number" : "Receiver's Account Number": receiversAccountNumber,
      "Bank": selectedBankDetails?.institutionName ?? "",
      "Amount": "NPR. ${amountController.text}",
      "Charge": "NPR. ${(validationResponse.details?.charge?.chargeAmount ?? 0).toString()}",
      "Remarks": remarkController.text
    };

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: "${validationResponse.message ?? ""}. Do you want to continue?",
        data: data,
        confirmed: checkOtpRequirementAndProceed,
      );
    }));
  }
  /// OTP  Required or not check
  void checkOtpRequirementAndProceed(bool confirmed) {
    if (customerDetails != null && customerDetails!.bankTransferOtp != null) {
      var otpRequestPojo = OtpRequestPojo("NPS", "0", amountController.text.toString(), false);
      if (confirmed) {
        context.read<BankBloc>().add(CheckOtpRequiredEvent(otpRequestPojo: otpRequestPojo));
      }
    } else {
      proceedToAuthorization();
    }
  }
  void navigateToVerificationView() async {
    final otp = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationView(onOtpVerified: (otp) {
          this.otp = otp;
        }),
      ),
    );
    if (otp != null) {
      proceedToAuthorization();
    }
  }
  void proceedToAuthorization() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
  }
  /// NPS payment
  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      final paymentRequest = ExpressNpsPaymentDTORequestPojo(
          accountNumber: selectedAccount.accountNumber,
          destinationAccountName: receiversAccountHolderNameController.text,
          destinationAccountBankCode: selectedBankDetails?.instrumentCode ?? "",
          destinationBankName: selectedBankDetails?.institutionName ?? "",
          isDestinationMobile: isMobile,
          destinationAccountNumber: receiversAccountNumber,
          amount: amountController.text,
          charge: charge,
          remarks: remarkController.text);
      print(paymentRequest.toJson());
      context.read<ExpressBankTransferBloc>().add(RequestPaymentExpresBankTransferNps(otp: otp ?? "", npsPaymentDTOPojo: paymentRequest));
    }
  }
  void navigateToSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.stringDetails ?? "";
      String transId = responseData.detail_TransactionIdentifier ?? "";

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('EEE d MMM kk:mm:ss').format(now);

      /**
       * transaction data
       */
      Map<String, String> transactionData = {
        'Transaction Id': transId,
        "Date/Time": formattedDate,
        'Service Name': widget.titleName,
        'Bank Name': customerDetails?.bank ?? "",
        'From Account': selectedAccount.mainCode ?? "",
        "Receiver's Bank Name": selectedBankDetails?.institutionName ?? "",
        isMobileReceiverSelected ? "Receiver's Mobile Number" : "Receiver's Account Number": receiversAccountNumber,
        'Amount': "NPR. ${amountController.text}",
        'Charge': "NPR. $charge",
        'Status': "SUCCESS",
        'Remarks': remarkController.text,
      };

      return TransactionSuccessView(
        transactionId: transId,
        data: transactionData,
        message: message,
      );
    }));
  }
}
