import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../network/repository/MobileTopUpRepository.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/DialogManager.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import '../widgets/accounts/bloc/AccountBloc.dart';
import '../widgets/accounts/bloc/AccountEvent.dart';
import '../widgets/accounts/repository/AccountRepository.dart';
import 'bloc/TopUpBloc.dart';
import 'bloc/TopUpEvent.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String tag = "MobileTopupView";

class MobileTopupView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  //final CustomerDetails customerDetails;

  const MobileTopupView(
      // {Key? key, required this.categoryDetails})
      {Key? key,
      required this.categoryDetails /*,
      required this.customerDetails*/
      })
      : super(key: key);

  @override
  State<MobileTopupView> createState() => _MobileTopupViewState();
}

class _MobileTopupViewState extends State<MobileTopupView> {
  late CategoryDetails categoryDetails;
  late CustomerDetails customerDetails;

  @override
  void initState() {
    super.initState();
    categoryDetails = widget.categoryDetails;
    // customerDetails = widget.customerDetails;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<MobileTopUpRepository>(
              create: (context) => MobileTopUpRepository()),
          RepositoryProvider<AccountRepository>(
              create: (context) => AccountRepository())
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TopUpBloc>(
              create: (context) => TopUpBloc(
                  mobileTopUpRepository: context.read<MobileTopUpRepository>()),
            ),
            BlocProvider<AccountBloc>(
                create: (context) => AccountBloc(
                    accountRepository: context.read<AccountRepository>())
                  ..add(FetchCustomerDetails()))
          ],
          child: TopupPage(
              categoryDetails:
                  categoryDetails /*,customerDetails: customerDetails*/),
        ),
      ),
    ));
  }
}

class TopupPage extends StatefulWidget {
  final CategoryDetails categoryDetails;

  //final CustomerDetails customerDetails;

  const TopupPage(
      {Key? key,
      required this.categoryDetails /*, required this.customerDetails*/
      })
      : super(key: key);

  @override
  State<TopupPage> createState() => _TopupPageState();
}

class _TopupPageState extends State<TopupPage> {
  late CategoryDetails categoryDetails;

  late CustomerDetails customerDetails;
  List<Services> serviceDetailList = [];
  late Map<String, String> topUpParams;

  late AccountDetail selectedAccount;

  String topUpAmount = '';
  int topUpAmountSelectedIndex = -1;

  bool showServicesTypes = false;
  bool showAmountView = false;
  bool showAmountRange = false;
  bool amountRangefield = true;
  String mobileNumber = '';
  String serviceName = '';
  String serviceIcon = '';
  String serviceIdentify = '';
  Services services1 = Services();

  String amountRange = '10,20,30,40,50,60';
  List<String> rangeData = [];

  final TextEditingController mobileNumberTextController =
      TextEditingController();
  final TextEditingController amountController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool mobileNumberError = false;
  bool amountError = false;
  bool selectedAccountError = false;
  FocusNode mobileNumberFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    categoryDetails = widget.categoryDetails;
    //customerDetails = widget.customerDetails;
    if (categoryDetails.services != null) {
      serviceDetailList = categoryDetails.services!;
    }
    splitAmountRange();
  }

  void splitAmountRange() {
    rangeData = amountRange.split(',');
  }

  @override
  void dispose() {
    mobileNumberTextController.clear(); // Clear the text in the TextField
    mobileNumberTextController.dispose();
    amountController.dispose();
    mobileNumberFocusNode.dispose();
    super.dispose();
  }

  void mPinReceived(String data) {
    AppLog.i(tag, "mPin on callback: $data");
    /* setState(() {
      topupRequest(data);
    });*/
    topupRequest(data);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TopUpBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context,
                key: const ObjectKey("requesting topup.."));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              TopUpResponse responseData = state.data;
              String message = responseData.message ?? "";
              String transId = responseData.transactionIdentifier ?? "";

              Map<String, String> data = {
                "Service :": "${categoryDetails.name}",
                "Transaction Id :": transId
              };
              return TransactionSuccessView(
                data: data,
                transactionId: transId,
                message: message,
              );
            }));
            break;

          case Status.error:
            LoadingDialog.hide(context);
            Toastutils.showToast(state.exception.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
    );
    // return topUpView();
  }

  Widget topUpView() {
    return BlocListener<AccountBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context,
                key: const ObjectKey("requesting AccountInfo.."));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            CustomerDetailResponse customerDetailResponse = state.data;
            customerDetails = customerDetailResponse.details!;
            break;

          case Status.error:
            LoadingDialog.hide(context);
            Toastutils.showToast(state.exception.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Container(
        color: Palette.getBackgroundColorWithOpacity(),
        child: Column(
          children: [
            AppToolbarView(titleName: AppLocalizations.of(context)!.topUp),
            mobileTopUpMainView(),
          ],
        ),
      ),
    );
  }

  Widget mobileTopUpMainView() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            inputFieldLayout(context),
            // recentTransactionView(),
          ],
        ),
      ),
    );
  }

  Widget inputFieldLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                color: Theme.of(context).colorScheme.secondary,
                height: 100,
                child: AccountSpinnerView(
                  onAccountSelected: (AccountDetail accountDetails) {
                    AppLog.i(
                        tag, "on account selected: ${accountDetails.mainCode}");
                    //setState(() {
                    selectedAccount = accountDetails;
                    selectedAccountError = false;
                    //});
                  },
                ),
              ),
            ),
            Column(
              children: [
                mobileNumberField(),
                servicesTypes(),
                // disclaimerContactText(),
                const SizedBox(
                  height: 10,
                ),
                amountView(),
                buttonProceed(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget mobileNumberField() {
    mobileNumberTextController.text = mobileNumber;
    mobileNumberTextController.selection = TextSelection(
        baseOffset: mobileNumber.length, extentOffset: mobileNumber.length);

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.mobileNumber),
          const SizedBox(height: 5),
          //Textfield and contact access icon
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        focusNode: mobileNumberFocusNode,
                        controller: mobileNumberTextController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        onChanged: (value) {
                          mobileNumberError = false;
                          setState(() {
                            mobileNumber = value;
                            serviceIcon = "";
                            serviceName = "";
                            if (value.isNotEmpty) {
                              showServicesTypes = value.length > 3;
                              showAmountView = value.length > 5;
                              mobileNumberTypes(value);
                            } else {
                              showServicesTypes = false;
                              showAmountView = false;
                            }
                          });
                        },
                        onTap: () {
                          requestFocus();
                        },
                        decoration: InputDecoration(
                          filled: true,
                          // fillColor: Palette.editTextBgColor,
                          border: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: getBorderColor(), width: 0.6),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: getBorderColor(), width: 1),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: getBorderColor(), width: 1),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 15.0,
                          ),
                          errorText: mobileNumberError
                              ? "Invalid mobile number"
                              : null,
                          suffixIcon: SizedBox(
                            height: 4,
                            width: 4,
                            child: Image.asset(
                              'assets/icons/ic_new_phonebook.png',
                              color: Theme.of(context).iconTheme.color,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  setState(() {
                    mobileNumber = customerDetails.mobileNumber;
                    // mobileNumber = "9840173991";
                    mobileNumberTextController.text = mobileNumber;
                    mobileNumberTypes(mobileNumber);
                    showServicesTypes = true;
                    showAmountView = true;
                    mobileNumberError = false;
                  });
                },
                child: Container(
                  height: 48,
                  width: 45,
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: const BorderRadius.all(Radius.circular(8))),
                  child: Center(
                    child: Image.asset(
                      'assets/icons/ic_phone.png',
                      fit: BoxFit.fill,
                      width: 28,
                      height: 28,
                      color: Palette.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  requestFocus() {
    setState(() {
      FocusScope.of(context).requestFocus(mobileNumberFocusNode);
    });
  }

  getBorderColor() {
    if (mobileNumberFocusNode.hasFocus) {
      return Palette.textFieldEditColor;
    } else {
      return Palette.editTextStrokeColor;
    }
  }

  Widget amountTextField() {
    amountController.text = topUpAmount;
    amountController.selection = TextSelection(
        baseOffset: topUpAmount.length, extentOffset: topUpAmount.length);
    return AppTextField(
        controller: amountController,
        maxLines: 1,
        keyboardType: TextInputType.number,
        isEnabled: true,
        onChanged: (value) {
          amountError = false;
          setState(() {
            topUpAmount = value;
          });
        },
        hasError: amountError,
        errorText: amountError ? "Amount cannot be empty" : "");
  }

  bool validateInputFields() {
    setState(() {
      mobileNumberError = !validateMobileNumber();
      amountError = !validateAmount();
      //selectedAccountError = !validateSelectedAccount();
    });

    if (!mobileNumberError &&
            !amountError /* &&
        selectedAccount != null &&
        !selectedAccountError*/
        ) {
      return true;
    } else {
      return false;
    }
  }

  bool validateMobileNumber() {
    String mobileNumber = mobileNumberTextController.text.toString();
    if (mobileNumber.length == 10 /* && mobileNumber.isValidPhone*/) {
      return true;
    } else {
      return false;
    }
  }

  bool validateAmount() {
    String amount = amountController.text.toString();
    if (amount.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  bool validateSelectedAccount() {
    if (selectedAccount != null) {
      return true;
    } else {
      return false;
    }
  }

  Widget servicesTypes() {
    return Visibility(
      visible: showServicesTypes,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 10, right: 10),
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                // color: Palette.white,
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                boxShadow: [
                  BoxShadow(
                    spreadRadius: 1,
                    color: Palette.boxShadowColor.withOpacity(0.2),
                  )
                ],
              ),
              child: ImageManager().loadNetworkImage(serviceIcon, 35, 35)

              /*Image(
                image: NetworkImage(serviceIcon),
                fit: BoxFit.fill,
              )*/
              ,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                serviceName,
                style: const TextStyle(
                    // color: Palette.primaryColor,
                    fontSize: 12,
                    fontFamily: Strings.fontFamily,
                    fontWeight: FontWeight.normal),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget disclaimerContactText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(AppLocalizations.of(context)!.disclaimerContactList,
          style: const TextStyle(
              color: Palette.disclaimerColor,
              fontSize: 10,
              fontFamily: Strings.fontFamily,
              fontWeight: FontWeight.normal)),
    );
  }

  Widget amountView() {
    return Visibility(
      visible: showAmountView,
      child: Padding(
        padding:
            const EdgeInsets.only(left: 10.0, right: 10, top: 5, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // amountField
            Text(AppLocalizations.of(context)!.amount),
            const SizedBox(height: 5),
            amountTextField(),
            const SizedBox(height: 5),
            amountList(), //amount range
          ],
        ),
      ),
    );
  }

  Widget buttonProceed() {
    return BlocBuilder<TopUpBloc, ApiResponseState>(builder: (context, state) {
      return GestureDetector(
        onTap: () {
          if (validateInputFields()) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    PaymentAuthenticationView(onDataSave: mPinReceived),
              ),
            );
          }
        },
        child: Container(
          margin: const EdgeInsets.only(
              top: 10.0, right: 10.0, left: 10.0, bottom: 30.0),
          height: 45,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
          ),
          child: Center(
            child: Text(
              AppLocalizations.of(context)!.next,
              style: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall!.color,
                  fontSize: 18,
                  fontFamily: Strings.fontFamily,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ),
      );
    });
  }

  Widget recentTransactionView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 500,
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.recentTransactions,
              style: const TextStyle(fontFamily: Strings.fontFamily),
            ),
            const Divider(
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }

  bool mobileNumberTypes(String mobileNumberArgs) {
    bool valid = false;
    AppLog.i(tag, jsonEncode(serviceDetailList));
    for (Services services in serviceDetailList) {
      try {
        List<String> prefixes = services.labelPrefix.toString().split(',');
        if (prefixes.isNotEmpty) {
          for (String prefix in prefixes) {
            if (mobileNumber.startsWith(prefix)) {
              setTopUpTypes(services);
              valid = true;
            }
          }
        }
      } catch (e) {
        AppLog.e(tag, "Sorry, Unable to find prefix. Please try again");
        return false;
      }
    }

    if (!valid) {
      AppLog.e(tag, "Invalid mobile number");
    }
    return valid;
  }

  void setTopUpTypes(Services services) {
    if (services.uniqueIdentifier != null) {
      serviceIdentify = services.uniqueIdentifier!;
    }
    serviceIcon = AppConstants.baseUrl +
        AppConstants.serviceImage +
        (services.icon ?? '');
    serviceName = services.uniqueIdentifier!;
    setState(() {
      showServicesTypes = true;
    });
  }

  Widget topUpSuccess(TopUpResponse topUpResponse) {
    return Text(
      topUpResponse.message.toString(),
      style: TextStyle(
          fontFamily: Strings.fontFamily,
          color: Palette.primaryColor,
          fontSize: 25),
    );
  }

  sucessfulMsg(TopUpResponse response) {
    DialogManager.showTransactionSuccessDialog1(
        description: "${response.message}",
        callback: () {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (BuildContext context) => const Dashboard()),
              (Route<dynamic> route) => false);
        });
  }

  exitView() {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (BuildContext context) => const Dashboard()),
        (Route<dynamic> route) => false);
  }

  void topupRequest(String mPin) {
    context.read<TopUpBloc>().add(TopupRequest(
          servicesIdentifier: serviceIdentify,
          amount: topUpAmount,
          mobileNumber: mobileNumber,
          accountNumber: selectedAccount.accountNumber!,
          mPin: mPin,
        ));
  }

  amountList() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(top: margin),
      child: ListView.builder(
        itemCount: rangeData.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                topUpAmount = rangeData[index].toString();
                topUpAmountSelectedIndex = index;
                amountError = false;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Container(
                height: 25,
                width: 100,
                decoration: BoxDecoration(
                    color: topUpAmountSelectedIndex == index
                        ? Palette.orange
                        : Palette.white,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    border:
                        Border.all(color: Palette.primaryColor, width: 1.0)),
                child: Center(
                  child: Text(
                    rangeData[index].toString(),
                    style: TextStyle(
                        color: topUpAmountSelectedIndex == index
                            ? Palette.white
                            : Palette.textColor,
                        fontSize: 14,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.normal),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

// void mobileNumberValidation(
//     String phone, Map<String, Services> serviceDetails) {
//   if (RegExp(Patterns.mobile).hasMatch(phone)) {
//     if (RegExp(Patterns.nCell).hasMatch(phone)) {setTopUpTypes(CategoryServiceConstants.ncell_prepaid_topup, serviceDetails[CategoryServiceConstants.ncell_prepaid_topup.toString()]!);
//     } else if (RegExp(Patterns.nCell).hasMatch(phone) || RegExp(Patterns.nCell).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.smartcell_topup, serviceDetails[CategoryServiceConstants.smartcell_topup.toString()]!);
//     } else if (RegExp(Patterns.ntcPostpaid).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.ntc_postpaid_topup, serviceDetails[CategoryServiceConstants.ntc_postpaid_topup.toString()]!);
//     } else if (RegExp(Patterns.ntcPostpaid).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.ntc_postpaid_topup, serviceDetails[CategoryServiceConstants.ntc_postpaid_topup.toString()]!);
//     } else if (RegExp(Patterns.cdma).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.cdma_online_topup, serviceDetails[CategoryServiceConstants.cdma_online_topup.toString()]!);
//     } else if (RegExp(Patterns.ntLandLine).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.adslv_online_topup, serviceDetails[CategoryServiceConstants.adslv_online_topup.toString()]!);
//     } else if (RegExp(Patterns.ntLandLine).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.adslu_online_topup, serviceDetails[CategoryServiceConstants.adslv_online_topup.toString()]!);
//     } else if (RegExp(Patterns.utl).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.utl_online_topup, serviceDetails[CategoryServiceConstants.utl_online_topup.toString()]!);
//     } else if (RegExp(Patterns.cdmaPostpaid).hasMatch(phone) || RegExp(Patterns.cdma).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.cdma_online_topup, serviceDetails[CategoryServiceConstants.cdma_online_topup.toString()]!);
//     } else {}
//   } else {
//     if (RegExp(Patterns.ntLandLine).hasMatch(phone)) {
//       setTopUpTypes(CategoryServiceConstants.adslu_online_topup, serviceDetails[CategoryServiceConstants.adslu_online_topup.toString()]!);
//     } else {
//       // view.showValidationError();
//     }
//   }
// }
}
