import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/InterBankTransferResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/IpsChargeResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/BankListView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/repository/BankListRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/bloc/BankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/BankTransferPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/ChargeAndValidationPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/IpsChargePojo.dart';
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
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/bankTransferSuccessView/BankTransferSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

const String tag = "InterBankTransfer";

class InterBankTransfer extends StatefulWidget {
  final QPayMerchantDetails? qPayMerchantDetails;

  const InterBankTransfer({Key? key, this.qPayMerchantDetails}) : super(key: key);

  @override
  State<InterBankTransfer> createState() => _InterBankTransferState();
}

class _InterBankTransferState extends State<InterBankTransfer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<BankRepository>(create: (context) => BankRepository()),
              RepositoryProvider<BankListRepository>(create: (context) => BankListRepository()),
              RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<BankBloc>(create: (context) => BankBloc(repository: context.read<BankRepository>())),
                BlocProvider<BankListBloc>(create: (context) => BankListBloc(bankListRepository: context.read<BankListRepository>())),
                BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())),
              ],
              child: BankTransferView(qPayMerchantDetails: widget.qPayMerchantDetails),
            )),
      ),
    );
  }
}

class BankTransferView extends StatefulWidget {
  final QPayMerchantDetails? qPayMerchantDetails;

  const BankTransferView({super.key, this.qPayMerchantDetails});

  @override
  State<BankTransferView> createState() => _BankTransferViewState();
}

class _BankTransferViewState extends State<BankTransferView> {
  final String TAG = "BankTransferView";

  late AccountDetail selectedAccount;
  bool destinationAccountNumberError = false;
  bool accountHoldersNameError = false;
  bool amountError = false;

  final formKey = GlobalKey<FormState>();
  final destinationAccountKey = GlobalKey<FormFieldState>();
  final accountHoldersNameKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController destinationAccountNumberController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  int amountTappedIndex = -1;

  BankDetails? selectedBankDetails;

  late AppLocalizations localizations;
  CustomerDetails? customerDetails;
  IpsChargeResponse? ipsChargeResponse;

  String? otp;

  @override
  void initState() {
    super.initState();
    context.read<BankListBloc>().add(BankListFetch(isCoop: false));
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());

    if (widget.qPayMerchantDetails != null) {
      if (widget.qPayMerchantDetails != null) {
        if (widget.qPayMerchantDetails!.accountDetails?.accountName != null) {
          accountHoldersNameController.text = widget.qPayMerchantDetails!.accountDetails?.accountName ?? "";
        }

        if (widget.qPayMerchantDetails!.accountDetails?.accountNumber != null) {
          destinationAccountNumberController.text = widget.qPayMerchantDetails!.accountDetails?.accountNumber ?? "";
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return MultiBlocListener(
      listeners: [
        BlocListener<BankBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status case GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status case GlobalApiStatus.completed) {
              LoadingDialog.hide(context);

              /**
               * validation and charge success state
               */
              if (state is ValidationAndFetchChargeSuccessState) {
                ChargeAndValidationPojo pojo = state.data;
                ipsChargeResponse = pojo.ipsChargeResponse;
                showConfirmView(pojo);
              }

              /**
               * otp check success state
               */
              else if (state is CheckOtpSuccessState) {
                OtpRequestResponse otpCheckResponse = state.data;
                if (otpCheckResponse.detail?.otpRequired == true) {
                  navigateToVerificationView();
                } else {
                  navigateToAuthenticationView();
                }
              }

              /**
               * Bank transfer payment success
               */
              if (state is BankTransferPaymentSuccessState) {
                InterBankTransferResponse responseData = state.data;
                if (responseData.detail != null && responseData.detail?.status != null) {
                  navigateToSuccessView(responseData);
                } else {}
              }
            } else {
              LoadingDialog.hide(context);
              ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            }
          },
        ),
        customerDetailBlocListener(),
        bankListBloc(),
      ],
      child: Stack(
        children: [
          CurvedToolBar(titleName: localizations.bankTransfer),
          Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(halfPadding),
                  child: SingleChildScrollView(child: inputFormView()),
                ),
              ),
            ),
          )
        ],
      ),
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

  BlocListener bankListBloc() {
    return BlocListener<BankListBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          const Center(child: CircularProgressIndicator());
        } else if (state.status == GlobalApiStatus.completed) {
          List<BankDetails> bankList = state.data ?? [];
          if (widget.qPayMerchantDetails != null) {
            var bankName = widget.qPayMerchantDetails?.accountDetails?.bankName ?? "";

            for (var bank in bankList) {
              if (bank.bankId == widget.qPayMerchantDetails?.accountDetails?.bankCode) {
                setState(() {
                  selectedBankDetails = bank;
                });
                break;
              }
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
        }
      },
    );
  }

  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
          }),
          const SizedBox(height: margin * 1.5),
          selectBankView(),
          const SizedBox(height: margin),
          destinationAccountHolderView(),
          const SizedBox(height: margin),
          accountHoldersName(),
          const SizedBox(height: margin),
          amountView(),
          const SizedBox(height: margin),
          /* amountList(),
          const SizedBox(height: margin),*/
          remarksField(),
          const SizedBox(height: margin),
          proceedBtn(),

          /*RecentTransactionView(
                          recentTransactionPojo: RecentTransactionPojo(
                              serviceOf: "",
                              hasAssociatedId: false,
                              hasCategoryId: false,
                              associatedId: 0,
                              categoryId: 0),
                        )*/
        ],
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            var chargePojo = IpsChargePojo(
              amountController.text.toString(),
              selectedBankDetails!.bankId.toString(),
              false,
            );

            var accountPojo = AccountValidationPojo(
              accountNumber: destinationAccountNumberController.text.toString(),
              accountHolder: accountHoldersNameController.text.toString(),
              bankId: selectedBankDetails?.bankId ?? "",
              isCoop: false,
            );

            context.read<BankBloc>().add(
                  ValidateAndFetchIpsChargeEvent(
                    chargePojo: chargePojo,
                    accountValidationPojo: accountPojo,
                  ),
                );
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectedBankDetails == null) {
      Toastutils.showToast("Please select bank");
      return false;
    }
    return true;
  }

  Widget selectBankView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return BankListView(
                bankDetailsResult: bankDetailsResult,
              );
            }));
          },
          child: AppSpinner(title: selectedBankDetails?.bankName ?? localizations.selectBank),
        ),
        /*Visibility(
            visible: (selectedBankDetails == null),
            child: const Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                "Please select destination bank",
                style: TextStyle(color: Palette.red),
              ),
            ))*/
      ],
    );
  }

  void bankDetailsResult(BankDetails bankDetails) {
    setState(() {
      this.selectedBankDetails = bankDetails;
    });
  }

  Widget destinationAccountHolderView() {
    return AppTextField(
      label: localizations.destinationAccountNumber,
      keyboardType: TextInputType.text,
      controller: destinationAccountNumberController,
      maxLines: 1,
      formFieldKey: destinationAccountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.destinationAccountNumberIsRequired;
        }
        return null;
      },
    );
  }

  Widget accountHoldersName() {
    return AppTextField(
      label: localizations.accountHolderName,
      keyboardType: TextInputType.text,
      controller: accountHoldersNameController,
      maxLines: 1,
      formFieldKey: accountHoldersNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.accountHoldersNameIsRequired;
        }
        return null;
      },
    );
  }

  Widget amountView() {
    return AppTextField(
      label: localizations.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      hasError: amountError,
      maxLines: 1,
      formFieldKey: amountKey,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
      onChanged: (value) {},
    );
  }

  Widget amountList() {
    List<String> amountList = ["100", "200", "500", "1000", "2000", "5000"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
          itemCount: amountList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return AmountChip(
              amount: amountList[index],
              index: index,
              tappedIndex: amountTappedIndex,
              onTap: (index) {
                setState(() {
                  amountTappedIndex = index;
                });
              },
            );
          }),
    );
  }

  Widget remarksField() {
    return AppTextField(
      label: localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 1,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Remarks is required";
        }
        return null;
      },
    );
  }

  /*getCustomerDetails() async {
    CustomerDetails? customerDetails = await SharedPreferenceManager.getCustomerDetails();
    this.customerDetails = customerDetails;
    AppLog.i("InterBankTransfer", "customer details: ${jsonEncode(customerDetails)}");
  }*/

  void showConfirmView(ChargeAndValidationPojo pojo) {
    Map<String, String> data = {"From Account": selectedAccount.accountNumber ?? "", "Bank": selectedBankDetails?.bankName ?? "", "Receiver's Account Number": destinationAccountNumberController.text.toString(), "Receiver's Name": accountHoldersNameController.text.toString(), "Amount": "${localizations.currency} ${amountController.text.toString()}", "Charge": "${localizations.currency} ${pojo.ipsChargeResponse.details.toString()}", "Remarks": remarksController.text.toString()};

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: pojo.validationResponse?.message ?? "",
        data: data,
        confirmed: checkOtpRequirementAndProceed,
      );
    }));
  }

  void checkOtpRequirementAndProceed(bool confirmed) {
    /**
     * check otp requirement and proceed to payment
     */
    AppLog.i("InterBankTransfer", "Otp Required: ${customerDetails?.bankTransferOtp}");

    if (customerDetails != null && customerDetails!.bankTransferOtp != null) {
      var otpRequestPojo = OtpRequestPojo("CONNECT_IPS", "0", amountController.text.toString(), false);
      if (confirmed) {
        context.read<BankBloc>().add(CheckOtpRequiredEvent(otpRequestPojo: otpRequestPojo));
      }
    } else {
      navigateToAuthenticationView();
    }
  }

  void navigateToVerificationView() async {
    /*Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationView(
          onOtpVerified: (otp) {
            this.otp = otp;
            navigateToAuthenticationView();
          },
        ),
      ),
    );*/

    final otp = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationView(onOtpVerified: (otp) {
          this.otp = otp;
        }),
      ),
    );
    if (otp != null) {
      navigateToAuthenticationView();
    }
  }

  void navigateToAuthenticationView() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
    );
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      BankTransferPojo bankTransferPojo = BankTransferPojo(
        accountNumber: selectedAccount.accountNumber ?? "",
        amount: amountController.text.toString(),
        charge: (ipsChargeResponse?.details ?? "").toString(),
        destinationBankId: selectedBankDetails?.bankId ?? "",
        destinationBankName: selectedBankDetails?.bankName ?? "",
        //destinationBranchId: "destinationBranchId",
        //destinationBranchName: "destinationBranchName",
        destinationName: accountHoldersNameController.text.toString(),
        destinationAccountNumber: destinationAccountNumberController.text.toString(),
        remarks: remarksController.text.toString(),
        mPin: mPin,
        otp: otp ?? "",
        skipValidation: true,
        isCoop: false,
      );

      context.read<BankBloc>().add(BankTransferEvent(bankTransferPojo: bankTransferPojo));
    }
  }

  void navigateToSuccessView(InterBankTransferResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.detail?.transactionIdentifier ?? "";

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('EEE d MMM kk:mm:ss').format(now);

      /**
       * transaction data
       */
      Map<String, String> transactionData = {localizations.transactionId: transId, localizations.transactionTime: formattedDate, localizations.service: localizations.bankTransfer, localizations.transactionAmount: "${localizations.currency} ${amountController.text.toString()}", localizations.charge: (ipsChargeResponse?.details ?? "").toString(), localizations.bankName: selectedBankDetails?.bankName ?? "", localizations.receiversAccountNumber: destinationAccountNumberController.text.toString(), localizations.initiator: selectedAccount.accountNumber ?? "", localizations.remarks: remarksController.text.toString()};

      return BankTransferSuccessView(
        transactionData: transactionData,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
