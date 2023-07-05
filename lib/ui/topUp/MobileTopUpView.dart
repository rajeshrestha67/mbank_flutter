import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import '../../configs/Patterns.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/repository/MobileTopUpRepository.dart';
import '../../support/constants/CategoryServiceConstants.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/DialogManager.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import 'bloc/TopUpBloc.dart';
import 'bloc/TopUpEvent.dart';

class MobileTopupView extends StatefulWidget {
  final CategoryDetails categoryDetails;
  final CustomerDetails customerDetails;

  const MobileTopupView(
      {Key? key, required this.categoryDetails, required this.customerDetails})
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
    customerDetails = widget.customerDetails;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MobileTopUpRepository>(
          create: (context) => MobileTopUpRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TopUpBloc>(
            create: (context) => TopUpBloc(
              mobileTopUpRepository: context.read<MobileTopUpRepository>(),
            ),
          )
        ],
        child: TopupPage(
            categoryDetails: categoryDetails, customerDetails: customerDetails),
      ),
    ));
  }
}

class TopupPage extends StatefulWidget {
  final CategoryDetails categoryDetails;
  final CustomerDetails customerDetails;

  const TopupPage(
      {Key? key, required this.categoryDetails, required this.customerDetails})
      : super(key: key);

  @override
  State<TopupPage> createState() => _TopupPageState();
}

class _TopupPageState extends State<TopupPage> {
  late CategoryDetails categoryDetails;
  late CustomerDetails customerDetails;
  List<Services> serviceDetailList = [];
  late Map<String, String> topUpParams;
  String selectedValue = '';
  int selectedIndex = -1;
  final TextEditingController mobileNumberTextController =
      TextEditingController();
  bool showServicesTypes = false;
  bool showAmountRange = false;
  bool amountRangefield = true;
  String mobileNumber = '';
  String serviceName = '';
  String serviceIcon = '';
  String serviceIdentify = '';
  Services services1 = Services();

  String saveMpin='';
  String amountRange = '10,20,30,40,50,60';
  List<String> rangeData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    categoryDetails = widget.categoryDetails;
    customerDetails = widget.customerDetails;
    serviceDetailList = categoryDetails.services!;
    splitAmountRange();
  }

  void splitAmountRange() {
    rangeData = amountRange.split(',');
  }

  @override
  void dispose() {
    // TODO: implement dispose
    mobileNumberTextController.clear(); // Clear the text in the TextField
    mobileNumberTextController.dispose();

    super.dispose();
  }
  void mPinReceived(String data) {
    setState(() {
      saveMpin = data;
      print('sucessfull mpin $saveMpin');

      loginRequest(saveMpin);

    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TopUpBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context, key: ObjectKey("topup.."));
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
            Toastutils.showToast(state.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Column(
        children: [
          const AppToolbarView(titleName: Strings.topUp),
          mobileTopUpMainView(),
        ],
      ),
    );
  }

  Widget mobileTopUpMainView() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            firstCardView(),
            recentTransactionView(),
          ],
        ),
      ),
    );
  }

  Widget firstCardView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        width: double.infinity,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            color: Palette.white),
        child: Column(
          children: [
            /*  Container(
              color: Colors.indigoAccent,
              height: 100,
              child: const AccountView(),
            ),*/
            SizedBox(
              height: 100,
              child: AccountSpinnerView(
                onAccountSelected: (AccountDetail accountDetails) {
                  print("on account selected: ${accountDetails.mainCode}");
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            mobileNumberField(),
            servicesTypes(),
            disclaimerContactText(),
            const SizedBox(
              height: 20,
            ),
            amountRangeField(),
            buttonProceed(),
          ],
        ),
      ),
    );
  }

  Widget mobileNumberField() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(Strings.mobileNumber),
          const SizedBox(
            height: 5,
          ),
          //Textfield and contact access icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  height: 50.0,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: mobileNumberTextController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              setState(() {
                                value = mobileNumberTextController.text;
                                phoneNumberTypes(value);
                                showServicesTypes = true;
                                showAmountRange = true;
                              });
                            } else {
                              setState(() {
                                showServicesTypes = false;
                                showAmountRange = false;
                              });
                            }
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 10.0,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset('assets/icons/ic_phonebook.png',
                            fit: BoxFit.contain,
                            width: 40,
                            height: 40,
                            color: Palette.primaryColor),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    mobileNumber = customerDetails.mobileNumber;
                    mobileNumberTextController.text = mobileNumber;
                    phoneNumberTypes(mobileNumber);
                    showServicesTypes = true;
                  });
                },
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: const BoxDecoration(
                      color: Palette.primaryColor,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(8),
                          bottomRight: Radius.circular(8))),
                  child: Center(
                    child: Image.asset('assets/icons/ic_smart_phone.png',
                        fit: BoxFit.fill,
                        width: 25,
                        height: 25,
                        color: Palette.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
              height: 30,
              width: 35,
              decoration: BoxDecoration(
                  color: Palette.white,
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                  boxShadow: [
                    BoxShadow(
                        spreadRadius: 1,
                        color: Palette.boxShadowColor.withOpacity(0.2))
                  ]),
              child: Image(
                image: NetworkImage(serviceIcon),
                fit: BoxFit.fill,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                serviceName,
                style: const TextStyle(
                    color: Palette.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.normal),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget disclaimerContactText() {
    return const Padding(
      padding: EdgeInsets.all(10.0),
      child: Text(Strings.disclaimerContactList,
          style: TextStyle(
              color: Palette.disclaimerColor,
              fontSize: 10,
              fontWeight: FontWeight.normal)),
    );
  }

  Widget amountRangeField() {
    return Visibility(
      child: Padding(
        padding:
            const EdgeInsets.only(left: 10.0, right: 10, top: 5, bottom: 20),
        child: Column(
          children: [
            //amountField
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(Strings.amount),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  height: 50.0,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: TextField(
                    controller: TextEditingController(text: selectedValue),
                    keyboardType: TextInputType.number,
                    enabled: false,
                    onChanged: (value) {
                      setState(() {
                        // value=_textEditingControllerAmount.text;
                        selectedValue = value;
                      });
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 10.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),

            //amount range

            Container(
              height: 50,
              margin: const EdgeInsets.all(10.0),
              child: ListView.builder(
                itemCount: rangeData.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedValue = rangeData[index].toString();
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 25,
                        width: 100,
                        decoration: BoxDecoration(
                            color: selectedIndex == index
                                ? Palette.primaryColor
                                : Palette.white,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(6)),
                            border: Border.all(
                                color: Palette.primaryColor, width: 1.0)),
                        child: Center(
                          child: Text(
                            rangeData[index].toString(),
                            style: TextStyle(
                                color: selectedIndex == index
                                    ? Palette.white
                                    : Palette.textColor,
                                fontSize: 14,
                                fontWeight: FontWeight.normal),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buttonProceed() {
    return BlocBuilder<TopUpBloc, ApiResponseState>(builder: (context, state) {
      return GestureDetector(
        onTap: () {
          Navigator.push(context,MaterialPageRoute(builder: (context)=> PaymentAuthenticationView(onDataSave: mPinReceived,)));



        },
        child: Container(
          margin: const EdgeInsets.only(
              top: 10.0, right: 10.0, left: 10.0, bottom: 30.0),
          height: 45,
          decoration: const BoxDecoration(
            color: Palette.primaryColor,
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          child: const Center(
            child: Text(
              Strings.next,
              style: TextStyle(
                  color: Palette.white,
                  fontSize: 18,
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
          children: const [
            Text(
              Strings.recentTransactions,
              style: TextStyle(color: Palette.primaryColor),
            ),
            Divider(
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }

  bool phoneNumberTypes(String data) {
    bool valid = false;
    for (Services services in serviceDetailList) {
      try {
        List<String> prefixes = services.labelPrefix.toString().split(',');

        if (prefixes.isNotEmpty) {
          for (String prefix in prefixes) {
            if (mobileNumber.startsWith(prefix)) {
              setTopUpTypes(
                  CategoryServiceConstants.ncell_prepaid_topup, services);
              valid = true;
            }
          }
        }
      } catch (e) {
        print("Sorry, Unable to find prefix. Please try again");
        return false;
      }
    }

    if (!valid) {
      print("Invalid mobile number");
    }
    return valid;
  }

  void setTopUpTypes(CategoryServiceConstants topUpTypes, Services services) {
    if (services != null) {
      if (services.uniqueIdentifier != null) {
        serviceIdentify = services.uniqueIdentifier!;
      }
      serviceIcon = AppConstants.baseUrl +
          AppConstants.serviceImage +
          (services.icon ?? '');
      serviceName = services.uniqueIdentifier!;
      if (services.priceInput == true) {
        if (services.priceRange != null) {
          // rangeData=services.priceRange.split(',');
        }
      } else {}
      setState(() {
        showAmountRange = true;
        showServicesTypes = true;
      });
    } else {
      // Update the flag to false
      setState(() {
        showServicesTypes = false;
      });
    }
  }

  void sendDataToParent() {
    // Invoke the callback function wi
  }

  Widget topUpSuccess(TopUpResponse topUpResponse) {
    return Text(
      topUpResponse.message.toString(),
      style: const TextStyle(color: Palette.primaryColor, fontSize: 25),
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

  void loginRequest(String saveMpin) {
    context.read<TopUpBloc>().add(TopupRequest(
      servicesIdentifier: serviceIdentify,
      amount: selectedValue,
      mobileNumber: mobileNumber,
      accountNumber: "001appdemoaccount",
      mPin: saveMpin,
    ));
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
