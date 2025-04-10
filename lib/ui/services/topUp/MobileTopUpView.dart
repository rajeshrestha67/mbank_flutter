import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MobileTopUpRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/bloc/TopUpState.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountState.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/CashbackPojo.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackBloc.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/repository/CashbackRepository.dart';

import 'bloc/TopUpBloc.dart';
import 'bloc/TopUpEvent.dart';

const String tag = "MobileTopUpView";

class MobileTopUpView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const MobileTopUpView({Key? key, required this.categoryDetails}) : super(key: key);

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
          RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
          RepositoryProvider<MobileTopUpRepository>(create: (context) => MobileTopUpRepository()),
          RepositoryProvider<CashbackRepository>(create: (context) => CashbackRepository())
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TopUpBloc>(create: (context) => TopUpBloc(mobileTopUpRepository: context.read<MobileTopUpRepository>())),
            BlocProvider<CashbackBloc>(create: (context) => CashbackBloc(cashbackRepository: context.read<CashbackRepository>())),
            BlocProvider<CustomerDetailBloc>(
                create: (context) =>
                    CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>()) /*..add(FetchCustomerDetailFromDBEvent())*/)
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
  RecentTransactionDetails? recentTransactionDetails;

  List<Services> serviceDetailList = [];
  late Map<String, String> topUpParams;

  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;

  int topUpAmountSelectedIndex = -1;

  bool showServicesTypes = false;
  bool showAmountView = false;
  bool showAmountRange = false;
  bool amountRangefield = true;

  String serviceName = '';
  String serviceIcon = '';
  String serviceIdentify = '';

  final TextEditingController mobileNumberTextController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final mobileNumberKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();


  late AppLocalizations localization;
  CashbackApiResponse? cashbackApiResponse;

  @override
  void initState() {
    super.initState();
    categoryDetails = widget.categoryDetails;
    if (categoryDetails.services != null) {
      serviceDetailList = categoryDetails.services!;
    }
    AppLog.i("CategoryDetails", jsonEncode(categoryDetails));
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  void dispose() {
    mobileNumberTextController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return MultiBlocListener(
      listeners: [
        BlocListener<TopUpBloc, GlobalApiResponseState>(
          listener: (context, state) {
            switch (state.status) {
              case GlobalApiStatus.loading:
                LoadingDialog.show(context, key: const ObjectKey("requesting top up.."));
                break;
              case GlobalApiStatus.completed:
                LoadingDialog.hide(context);

                /**
                 * Top up payment success
                 */
                if (state is TopUpPaymentSuccessState) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    TopUpResponse responseData = state.data;
                    String message = responseData.message ?? "";
                    String transId = responseData.transactionIdentifier ?? "";
                    Map<String, String> data = {localization.service: "${categoryDetails.name}", localization.transactionId: transId};

                    return TransactionSuccessView(
                      data: data,
                      transactionId: transId,
                      message: message,
                    );
                  }));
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
        ),
        customerDetailBlocListener(),
      ],
      child: formView(),
    );
  }

  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: localization.topUp),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  inputFieldLayout(context),
                  const SizedBox(height: halfMargin),
                  RecentTransactionView(
                    recentTransactionPojo: RecentTransactionPojo(serviceOf: "SERVICE", associatedId: categoryDetails.id),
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

  BlocListener customerDetailBlocListener() {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.completed:
            /*
                fetch customer details from db
                */
            if (state is FetchCustomerDetailFromDbSuccessState) {
              customerDetails = state.data;
              AppLog.i("MobileTopUpView", "customer details from db: ${jsonEncode(customerDetails)}");
              AppLog.i("MobileTopUpView", "customer mobile number: ${customerDetails?.mobileNumber}");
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
        child: Form(
          key: formKey,
          child: Column(
            children: [
              accountView(),
              mobileNumberFieldAndContactView(),
              servicesTypes(),
              const SizedBox(height: 10),
              amountView(),
              proceedBtn(),
            ],
          ),
        ),
      ),
    );
  }

  Widget accountView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        color: Theme.of(context).colorScheme.secondary,
        child: AccountSpinnerView(
          onAccountSelected: (AccountDetail accountDetails) {
            //setState(() {
            selectedAccount = accountDetails;
            //});
          },
        ),
      ),
    );
  }

  Widget mobileNumberFieldAndContactView() {
    // int mobileNumberLength = mobileNumberTextController.text.toString().length;
    // mobileNumberTextController.selection = TextSelection(baseOffset: mobileNumberLength, extentOffset: mobileNumberLength);

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          //Textfield and contact access icon
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              mobileNumberField(),
              const SizedBox(width: 5),
              selfMobileNumberIcon(),
            ],
          ),
        ],
      ),
    );
  }

  Widget mobileNumberField() {
    return Expanded(
      child: AppTextField(
        label: localization.mobileNumber,
        keyboardType: TextInputType.number,
        controller: mobileNumberTextController,
        maxLines: 1,
        formFieldKey: mobileNumberKey,
        onChanged: (value) {
          setState(() {
            serviceIcon = "";
            serviceName = "";
            if (value.isNotEmpty) {
              showServicesTypes = value.length > 4;
              showAmountView = value.length > 4;
              mobileNumberTypes();
            } else {
              showServicesTypes = false;
              showAmountView = false;
            }
          });
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return localization.mobileNumberIsRequired;
          }
          return null;
        },
      ),
    );
  }

  Widget selfMobileNumberIcon() {
    return GestureDetector(
      onTap: () {
        setState(() {
          mobileNumberTextController.text = customerDetails?.mobileNumber ?? "";
          if (mobileNumberTextController.text.isNotEmpty) {
            mobileNumberTypes();
            showServicesTypes = true;
            showAmountView = true;
          }
        });
      },
      child: Container(
        height: 48,
        width: 45,
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(8))),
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
    );
  }

  Widget amountTextField() {
    // int amountLength = amountController.text.toString().length;
    // amountController.selection = TextSelection(baseOffset: amountLength, extentOffset: amountLength);
    return AppTextField(
      controller: amountController,
      key: amountKey,
      maxLines: 1,
      keyboardType: TextInputType.number,
      isEnabled: true,
      onChanged: (value) {
        CashbackPojo cashbackPojo = CashbackPojo(
          serviceId: service.id.toString(),
          service: service.serviceCategoryName!,
          amount: double.tryParse(amountController.text.toString())!,
        );

        context.read<CashbackBloc>().add(GetCashbackEvent(cashbackPojo: cashbackPojo));
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localization.amountIsRequired;
        }
        return null;
      },
    );
  }

  bool validateInputFields() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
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

  Widget amountView() {
    return Visibility(
      visible: showAmountView,
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10, top: 5, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            amountTextField(),
            const SizedBox(height: 5),
            amountController.text.toString().isNotEmpty ? cashbackView() : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget proceedBtn() {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: AppButton(
          text: localization.proceed,
          onPressed: () {
            if (validateInputFields()) {
              Map<String, String> data = {
                localization.service: "${service.service}",
                localization.accountNo: selectedAccount.accountNumber!,
                localization.mobileNumber: mobileNumberTextController.text,
                localization.amount: "${localization.currency} ${amountController.text}",
              };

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
                      title: (categoryDetails.name != null) ? categoryDetails.name! : "",
                      data: data,
                      confirmed: proceedToTopUpPayment,
                    ),
                  );
                },
              );
            }
          }),
    );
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
                  "${localization.currency} ${amountController.text.toString()}",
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
      totalPayingAmount = double.tryParse(amountController.text.toString())! - cashback;
    }
    return totalPayingAmount;
  }

  void proceedToTopUpPayment(bool confirmed) {
    if (confirmed) {
      /*Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PaymentAuthenticationView(mPin: mPinAuthenticated)),
      );*/

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
    }
  }

  void mPinAuthenticated(String mPin) {
    context.read<TopUpBloc>().add(TopupRequest(
          servicesIdentifier: serviceIdentify,
          amount: amountController.text.toString(),
          mobileNumber: mobileNumberTextController.text.toString(),
          accountNumber: selectedAccount.accountNumber!,
          mPin: mPin,
        ));
  }

  bool mobileNumberTypes() {
    String mobileNumber = mobileNumberTextController.text.toString();
    bool valid = false;
    AppLog.i(tag, jsonEncode(serviceDetailList));
    for (Services service in serviceDetailList) {
      try {
        List<String> prefixes = service.labelPrefix.toString().split(',');
        if (prefixes.isNotEmpty) {
          for (String prefix in prefixes) {
            if (mobileNumber.startsWith(prefix)) {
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
      style: TextStyle(fontFamily: Strings.fontFamily, color: Palette.primaryColor, fontSize: 25),
    );
  }

  sucessfulMsg(TopUpResponse response) {
    DialogManager.showTransactionSuccessDialog1(
        description: "${response.message}",
        callback: () {
          Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (BuildContext context) => const Dashboard()), (Route<dynamic> route) => false);
        });
  }

  exitView() {
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (BuildContext context) => const Dashboard()), (Route<dynamic> route) => false);
  }

  void recentItem(RecentTransactionDetails item) {
    setState(() {
      showServicesTypes = true;
      showAmountView = true;
      mobileNumberTextController.text = item.serviceTo.toString();
      amountController.text = item.amount.toString();
    });
  }
}
