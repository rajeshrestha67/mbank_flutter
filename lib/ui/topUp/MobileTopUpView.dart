import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionView.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/CashbackPojo.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackBloc.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/repository/CashbackRepository.dart';

import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/repository/MobileTopUpRepository.dart';
import '../../support/utils/dialogs/DialogManager.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import 'bloc/TopUpBloc.dart';
import 'bloc/TopUpEvent.dart';

const String tag = "MobileTopUpView";

class MobileTopUpView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const MobileTopUpView({Key? key, required this.categoryDetails})
      : super(key: key);

  @override
  State<MobileTopUpView> createState() => _MobileTopUpViewState();
}

class _MobileTopUpViewState extends State<MobileTopUpView> {
  late CategoryDetails categoryDetails;

  @override
  void initState() {
    super.initState();
    categoryDetails = widget.categoryDetails;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<MobileTopUpRepository>(
            create: (context) => MobileTopUpRepository(),
          ),
          RepositoryProvider<CashbackRepository>(
            create: (context) => CashbackRepository(),
          )
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TopUpBloc>(
              create: (context) => TopUpBloc(
                  mobileTopUpRepository: context.read<MobileTopUpRepository>()),
            ),
            BlocProvider<CashbackBloc>(
              create: (context) => CashbackBloc(
                  cashbackRepository: context.read<CashbackRepository>()),
            )
          ],
          child: TopupPage(categoryDetails: categoryDetails),
        ),
      ),
    ));
  }
}

class TopupPage extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const TopupPage({Key? key, required this.categoryDetails}) : super(key: key);

  @override
  State<TopupPage> createState() => _TopupPageState();
}

class _TopupPageState extends State<TopupPage> {
  late CategoryDetails categoryDetails;
  late Services service;
  Details? recentTransactionDetails;

  List<Services> serviceDetailList = [];
  late Map<String, String> topUpParams;

  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;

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

  final TextEditingController mobileNumberTextController =
      TextEditingController();
  final TextEditingController amountController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool mobileNumberError = false;
  bool amountError = false;
  bool selectedAccountError = false;
  FocusNode mobileNumberFocusNode = FocusNode();

  late AppLocalizations localization;
  CashbackApiResponse? cashbackApiResponse;

  @override
  void initState() {
    super.initState();
    categoryDetails = widget.categoryDetails;
    if (categoryDetails.services != null) {
      serviceDetailList = categoryDetails.services!;
    }
    getCustomerDetails();
    AppLog.i("CategoryDetails", jsonEncode(categoryDetails));
  }

  /*Future<CustomerDetails?>*/
  getCustomerDetails() async {
    CustomerDetails? customerDetails =
        await SharedPreferenceManager.getCustomerDetails();
    setState(() {
      this.customerDetails = customerDetails;
      AppLog.i("MobileTopup view 1", jsonEncode(customerDetails));
    });
    //return customerDetails;
  }

  @override
  void dispose() {
    mobileNumberTextController.clear(); // Clear the text in the TextField
    mobileNumberTextController.dispose();
    amountController.dispose();
    mobileNumberFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return BlocListener<TopUpBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context,
                key: const ObjectKey("requesting top up.."));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              TopUpResponse responseData = state.data;
              String message = responseData.message ?? "";
              String transId = responseData.transactionIdentifier ?? "";
              Map<String, String> data = {
                localization.service: "${categoryDetails.name}",
                localization.transactionId: transId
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
            //Toastutils.showToast(state.exception.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: formView(),
    );
  }
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: AppLocalizations.of(context)!.topUp),
        Padding(
          padding:
          const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  inputFieldLayout(context),
                  const SizedBox(height: halfMargin,),
                  RecentTransactionView(
                    recentTransactionPojo: RecentTransactionPojo(
                      serviceOf: "SERVICE",
                      associatedId: categoryDetails.id,
                    ),
                    recentTransactionItem: recentItem,
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  void recentItem(Details item) {
    setState(() {
      showServicesTypes = true;
      showAmountView = true;
      mobileNumber = item.serviceTo.toString();
      mobileNumberTextController.text = mobileNumber;

      topUpAmount = item.amount.toString();
      amountController.text = topUpAmount;
    });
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
                proceedBtn(),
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
                              showServicesTypes = value.length > 4;
                              showAmountView = value.length > 4;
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
                    mobileNumber = customerDetails?.mobileNumber ?? "";
                    mobileNumberTextController.text = mobileNumber;
                    mobileNumberTypes(mobileNumberTextController.text);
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
          CashbackPojo cashbackPojo = CashbackPojo(
              serviceId: service.id.toString(),
              service: service.serviceCategoryName!,
              amount: double.tryParse(topUpAmount.toString())!);

          context
              .read<CashbackBloc>()
              .add(GetCashbackEvent(cashbackPojo: cashbackPojo));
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
            topUpAmount.isNotEmpty ? cashbackView() : const SizedBox.shrink()
          ],
        ),
      ),
    );
  }

  Widget proceedBtn() {
    return BlocBuilder<TopUpBloc, ApiResponseState>(builder: (context, state) {
      return Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: TextButton(
          onPressed: () {
            if (validateInputFields()) {
              Map<String, String> data = {
                localization.service: "${service.service}",
                localization.accountNo: selectedAccount.accountNumber!,
                localization.mobileNumber: mobileNumberTextController.text,
                localization.amount:
                    "${localization.currency} ${amountController.text}",
              };
              /*showDialog(
                context: context,
                builder: (context) {
                  return ConfirmDataView(
                    key: const ObjectKey("Confirm data"),
                    title: (categoryDetails.name != null)
                        ? categoryDetails.name!
                        : "",
                    data: data,
                    confirmed: proceed,
                  );
                },
              );*/
              showGeneralDialog(
                context: context,
                pageBuilder: (context, animation1, animation2) {
                  return Container();
                },
                transitionBuilder: (context, a1, a2, widget) {
                  return SizeTransition(
                    sizeFactor: a1,
                    child: ConfirmDataView(
                      key: const ObjectKey("Confirm data"),
                      title: (categoryDetails.name != null)
                          ? categoryDetails.name!
                          : "",
                      data: data,
                      confirmed: proceed,
                    ),
                  );
                },
              );
            }
          },
          style: btnStyleWithPrimaryColor(),
          child: Text(AppLocalizations.of(context)!.proceed),
        ),
      );
    });
  }

  Widget cashbackView() {
    return BlocListener<CashbackBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.completed) {
          setState(() {
            cashbackApiResponse = state.data;
          });
        }
      },
      child: cashbackApiResponse == null ? Container() : loadCashbackData(),
    );
  }

  Widget loadCashbackData() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    localization.transactionAmount,
                    style: regularTextStyle(Palette.textColor, false),
                  ),
                ),
                Text(
                  "${localization.currency} ${topUpAmount}",
                  style: ltMediumTextStyle(Palette.textColor),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    localization.toupCashback,
                    style: regularTextStyle(Palette.textColor, false),
                  ),
                ),
                Text(
                  "${localization.currency} ${cashbackApiResponse!.details}",
                  style: ltMediumTextStyle(Palette.textColor),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    localization.totalPayingAmount,
                    style: regularTextStyle(Palette.textColor, false),
                  ),
                ),
                Text(
                  "${localization.currency} ${getTotalPayingAmount()}",
                  style: ltMediumTextStyle(Palette.textColor),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  double getTotalPayingAmount() {
    // double totalPayingAmount = double.tryParse(cashbackApiResponse.details)! - double.tryParse(widget.cashbackPojo.amount)!;
    double totalPayingAmount = 0;
    if (cashbackApiResponse?.details case var cashback?) {
      totalPayingAmount = double.tryParse(topUpAmount)! - cashback;
    }
    return totalPayingAmount;
  }

  void proceed(bool confirmed) {
    if (confirmed) {
      /*Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PaymentAuthenticationView(mPin: mPinAuthenticated)),
      );*/

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
    }
  }

  void mPinAuthenticated(String mPin) {
    context.read<TopUpBloc>().add(TopupRequest(
          servicesIdentifier: serviceIdentify,
          amount: topUpAmount,
          mobileNumber: mobileNumber,
          accountNumber: selectedAccount.accountNumber!,
          mPin: mPin,
        ));
  }

  bool mobileNumberTypes(String mobileNumberArgs) {
    AppLog.i("MobileTopUp", "Validating mobile number: $mobileNumberArgs");

    bool valid = false;
    AppLog.i(tag, jsonEncode(serviceDetailList));
    for (Services service in serviceDetailList) {
      try {
        List<String> prefixes = service.labelPrefix.toString().split(',');
        if (prefixes.isNotEmpty) {
          for (String prefix in prefixes) {
            if (mobileNumberArgs.startsWith(prefix)) {
              setTopUpTypes(service);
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

  void setTopUpTypes(Services service) {
    if (service.uniqueIdentifier != null) {
      serviceIdentify = service.uniqueIdentifier!;
    }
    serviceIcon = AppConstants.serviceImage + (service.icon ?? '');
    serviceName = service.uniqueIdentifier!;
    this.service = service;
    /* setState(() {
      showServicesTypes = true;
    });*/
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
