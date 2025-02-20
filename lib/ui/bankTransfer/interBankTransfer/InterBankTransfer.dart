import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/InterBankTransferResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/IpsChargeResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/BankListView.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/bloc/BankBloc.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/bloc/BankEvent.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/BankTransferPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/ChargeAndValidationPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/IpsChargePojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/repository/BankRepository.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/bankTransferSuccessView/BankTransferSuccessView.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';
import 'package:mbank_app_flutter/ui/z_test_UI/TestUI.dart';

import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../widgets/accounts/AccountSpinnerView.dart';

const String tag = "InterBankTransfer";

class InterBankTransfer extends StatefulWidget {
  const InterBankTransfer({Key? key}) : super(key: key);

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
              RepositoryProvider<BankRepository>(
                create: (context) => BankRepository(),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ValidationBloc>(
                  create: (context) => BankBloc(
                    repository: context.read<BankRepository>(),
                  ),
                ),
                BlocProvider<OtpRequestBloc>(
                    create: (context) => BankBloc(
                          repository: context.read<BankRepository>(),
                        )),
                BlocProvider<BankTransferBloc>(
                  create: (context) => BankBloc(
                    repository: context.read<BankRepository>(),
                  ),
                )
              ],
              child: const BankTransferView(),
            )),
      ),
    );
  }
}

class BankTransferView extends StatefulWidget {
  const BankTransferView({super.key});

  @override
  State<BankTransferView> createState() => _BankTransferViewState();
}

class _BankTransferViewState extends State<BankTransferView> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  bool destinationAccountNumberError = false;
  bool accountHoldersNameError = false;
  bool amountError = false;

  final formKey = GlobalKey<FormState>();
  final destinationAccountKey = GlobalKey<FormFieldState>();
  final accountHoldersNameKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController accountHoldersNameController = TextEditingController();
  TextEditingController destinationAccountNumberController =
      TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  int amountTappedIndex = -1;

  BankDetails? selectedBankDetails;

  late AppLocalizations localizations;
  CustomerDetails? customerDetails;
  IpsChargeResponse? ipsChargeResponse;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            BlocListener<OtpRequestBloc, ApiResponseState>(
              listener: (context, state) {
                if (state.status == Status.loading) {
                  LoadingDialog.show(context, key: UniqueKey());
                } else if (state.status == Status.completed) {
                  LoadingDialog.hide(context);
                  OtpRequestResponse otpCheckResponse =
                      state.data as OtpRequestResponse;
                  if (otpCheckResponse.detail?.otpRequired == true) {
                    // Navigate to OTP Verification View
                    Toastutils.showToast("show otp view");
                  } else {
                    navigateToAuthenticationView();
                  }
                } else {
                  LoadingDialog.hide(context);
                  ErrorHandler.handleError(state.exception);
                }
              },
              child: Stack(
                children: [
                  CurvedToolBar(titleName: localizations.bankTransfer),
                  Padding(
                    padding:
                        const EdgeInsets.only(top: curvedToolbarBottomMargin),
                    child: Padding(
                      padding: const EdgeInsets.all(halfPadding),
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(cardRadius)),
                        child: Padding(
                          padding: const EdgeInsets.all(padding),
                          child: SingleChildScrollView(child: inputFormView()),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            BlocListener<BankTransferBloc, ApiResponseState>(
              listener: (context, state) {
                if (state.status == Status.loading) {
                  LoadingDialog.show(context, key: UniqueKey());
                } else if (state.status == Status.completed) {
                  LoadingDialog.hide(context);
                  InterBankTransferResponse responseData = state.data;
                  if (responseData.detail != null &&
                      responseData.detail?.status != null) {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      String message = responseData.message ?? "";
                      String transId =
                          responseData.detail?.transactionIdentifier ?? "";

                      DateTime now = DateTime.now();
                      String formattedDate =
                          DateFormat('EEE d MMM kk:mm:ss').format(now);

                      /**
                           * transaction data
                           */
                      Map<String, String> transactionData = {
                        localizations.transactionId: transId,
                        localizations.transactionTime: formattedDate,
                        localizations.service: localizations.bankTransfer,
                        localizations.transactionAmount:
                            "${localizations.currency} ${amountController.text.toString()}",
                        localizations.charge:
                            (ipsChargeResponse?.details ?? "").toString(),
                        localizations.bankName:
                            selectedBankDetails?.bankName ?? "",
                        localizations.receiversAccountNumber:
                            destinationAccountNumberController.text.toString(),
                        localizations.initiator:
                            selectedAccount.accountNumber ?? "",
                        localizations.remarks: remarksController.text.toString()
                      };

                      return BankTransferSuccessView(
                        transactionData: transactionData,
                        transactionId: transId,
                        message: message,
                      );
                    }));
                  } else {}
                } else {
                  LoadingDialog.hide(context);
                  ErrorHandler.handleError(state.exception);
                }
              },
              child: Container(),
            )
          ],
        ),
      ),
    );
  }

  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
            selectedAccountError = false;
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
          amountList(),
          const SizedBox(height: margin),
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
    return BlocListener<ValidationBloc, ApiResponseState>(
        listener: (context, state) {
          if (state.status == Status.loading) {
            LoadingDialog.show(context, key: UniqueKey());
          } else if (state.status == Status.completed) {
            LoadingDialog.hide(context);
            //show confirmation dialog
            ChargeAndValidationPojo pojo = state.data;
            ipsChargeResponse = pojo.ipsChargeResponse;
            showConfirmView(pojo);
          } else {
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception);
          }
        },
        child: AppButton(
            text: localizations.proceed,
            onPressed: () {
              if (validateData()) {
                var chargePojo = IpsChargePojo(
                  amountController.text.toString(),
                  selectedBankDetails!.bankId.toString(),
                  false,
                );

                var accountPojo = AccountValidationPojo(
                  accountNumber:
                      destinationAccountNumberController.text.toString(),
                  accountHolder: accountHoldersNameController.text.toString(),
                  bankId: selectedBankDetails?.bankId ?? "",
                  isCoop: false,
                );

                context.read<ValidationBloc>().add(
                      ValidateAndFetchIpsChargeEvent(
                        chargePojo: chargePojo,
                        accountValidationPojo: accountPojo,
                      ),
                    );
              }
            }));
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
          child: AppSpinner(
              title: selectedBankDetails?.bankName ?? localizations.selectBank),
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

  getCustomerDetails() async {
    CustomerDetails? customerDetails =
        await SharedPreferenceManager.getCustomerDetails();
    setState(() {
      this.customerDetails = customerDetails;
    });
  }

  void showConfirmView(ChargeAndValidationPojo pojo) {
    Map<String, String> data = {
      "From Account": selectedAccount.accountNumber ?? "",
      "Bank": selectedBankDetails?.bankName ?? "",
      "Receiver's Account Number":
          destinationAccountNumberController.text.toString(),
      "Receiver's Name": accountHoldersNameController.text.toString(),
      "Amount": "${localizations.currency} ${amountController.text.toString()}",
      "Charge":
          "${localizations.currency} ${pojo.ipsChargeResponse.details.toString()}",
      "Remarks": remarksController.text.toString()
    };

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: pojo.validationResponse?.message ?? "",
        data: data,
        confirmed: proceedToAuthorization,
      );
    }));
  }

  void proceedToAuthorization(bool confirmed) {
    /**
     * check otp requirement and proceed to payment
     */
    var otpRequestPojo = OtpRequestPojo(
        "CONNECT_IPS", "0", amountController.text.toString(), false);

    if (confirmed) {
      context
          .read<OtpRequestBloc>()
          .add(CheckOtpRequiredEvent(otpRequestPojo: otpRequestPojo));
    }
  }

  void navigateToAuthenticationView() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              PaymentAuthenticationView(mPin: mPinAuthenticated)),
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
        destinationAccountNumber:
            destinationAccountNumberController.text.toString(),
        remarks: remarksController.text.toString(),
        mPin: mPin,
        otp: "",
        skipValidation: true,
        isCoop: false,
      );

      context
          .read<BankTransferBloc>()
          .add(BankTransferEvent(bankTransferPojo: bankTransferPojo));
    }
  }
}
