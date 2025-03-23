import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/dataPack/bloc/dataPackPackageBloc/dataPackBloc.dart';
import 'package:mbank_app_flutter/ui/dataPack/model/DataPackHashResponse.dart';
import 'package:mbank_app_flutter/ui/dataPack/model/DataPackPackages.dart';
import 'package:mbank_app_flutter/ui/dataPack/model/DataPackPayResponse.dart';

import '../../configs/Dimens.dart';
import '../../network/ErrorHandler.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'repository/DataPackRepository.dart';
import '../../support/utils/SharedPreferenceManager.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../../support/utils/extensions/AppLog.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import '../transactionSuccessView/TransactionSuccessView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';

class DataPackPurchaseView extends StatefulWidget {
  final Services services;
  final DataPackPackages dataPackPackage;

  const DataPackPurchaseView({super.key, required this.services, required this.dataPackPackage});

  @override
  State<DataPackPurchaseView> createState() => _DataPackPurchaseViewState();
}

class _DataPackPurchaseViewState extends State<DataPackPurchaseView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<DataPackRepository>(create: (context) => DataPackRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<DataPackBloc>(
                create: (context) => DataPackBloc(dataPackRepository: context.read<DataPackRepository>()),
              ),
            ],
            child: DataPackViewPage(
              services: widget.services,
            ),
          ),
        ),
      ),
    );
  }
}

class DataPackViewPage extends StatefulWidget {
  final Services services;

  const DataPackViewPage({super.key, required this.services});

  @override
  State<DataPackViewPage> createState() => _DataPackViewPageState();
}

class _DataPackViewPageState extends State<DataPackViewPage> {
  String tag = "Data Pack View";

  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;
  DataPackPackages? selectedDataPackPackage;
  DataPackHashResponse selectedHashResponse = DataPackHashResponse();

  bool isDataVisible = false;
  bool showAmountView = false;

  TextEditingController mobileNumberTextController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final mobileNumberKey = GlobalKey<FormFieldState>();

  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode selectDataPackFocusNode = FocusNode();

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

  @override
  void initState() {
    super.initState();
    getCustomerDetails();
  }

  getCustomerDetails() async {
    CustomerDetails? customerDetails = await SharedPreferenceManager.getCustomerDetails();
    setState(() {
      this.customerDetails = customerDetails;
      AppLog.i("MobileTopup view 1", jsonEncode(customerDetails));
    });
  }

  void resetALl() {
    setState(() {
      mobileNumberTextController.clear();
      isDataVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DataPackBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: const ObjectKey("requesting Data Pack.."));
            break;

          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state.data is DataPackPayResponse) {
              DataPackPayResponse responseData = state.data;
              String message = responseData.message ?? "";
              String transId = responseData.transactionIdentifier ?? "";

              Map<String, String> data = {
                "Service :": "${widget.services.service}",
                "Transaction Id :": transId,
              };

              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return TransactionSuccessView(
                  data: data,
                  transactionId: transId,
                  message: message,
                );
              }));
            } else {
              Toastutils.showToast('Unexpected response data');
            }
            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
            break;
        }
      },
      child: inputFormField(),
    );
  }

  Widget inputFormField() {
    return Stack(children: [
      CurvedToolBar(titleName: widget.services.service),
      Padding(
        padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
          elevation: 4,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AccountSpinnerView(
                    onAccountSelected: (AccountDetail accountDetails) {
                      selectedAccount = accountDetails;
                    },
                  ),
                  const SizedBox(height: margin),
                  mobileNumberFieldAndContactView(),
                  const SizedBox(height: margin),
                  selectDataPackView(),
                  selectedPackageDetails(),
                  const SizedBox(height: margin),
                  proceedBtn(),
                ],
              ),
            ),
          ),
        ),
      )
    ]);
  }

  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () {
          if (mobileNumberTextController.text.length != 10) {
            showMobileNumberErrorDialog('Please enter a valid mobile number');
          } else {
            showConfirmView();
          }
        });
  }

  void showConfirmView() {
    Map<String, String> data = {
      "Service Name": widget.services.service ?? "",
      "Account Number": selectedAccount.accountNumber ?? "",
      "Amount":"some amount",
    };

    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: "",
        data: data,
        confirmed: proceedToAuthorization,
      );
    }));
  }

  Widget mobileNumberFieldAndContactView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 5),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            mobileNumberField(),
            const SizedBox(width: 5),
            selfMobileNumberIcon(),
          ],
        ),
      ],
    );
  }

  Widget mobileNumberField() {
    return Expanded(
      child: AppTextField(
        label: context.localizations.mobileNumber,
        keyboardType: TextInputType.number,
        controller: mobileNumberTextController,
        maxLines: 1,
        formFieldKey: mobileNumberKey,
        onChanged: (value) {
          setState(() {
            if (value.isNotEmpty) {
              showAmountView = true;
            } else {
              showAmountView = false;
            }
          });
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return context.localizations.mobileNumberIsRequired;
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
          showAmountView = true;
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

  Widget selectDataPackView() {
    return Container();
    /* return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => DataPackPackageList(
              hashResponseCallBack: onHashResponse,
              dataPackCallBack: onDataPackSelected,
              serviceIdentifier: widget.services.uniqueIdentifier!,
            ),
          ),
        );
      },
      child: AppSpinner(title: selectedDataPackPackage?.name ?? "Select package"),
    );*/
  }

  Widget selectedPackageDetails() {
    return Padding(
      padding: const EdgeInsets.only(left: doublePadding, bottom: doublePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: isDataVisible,
            child: Text("selectedDataPackPackage.description.toString()"),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          Visibility(
            visible: isDataVisible,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment Amount:'),
                Text("some amount Rs."),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool validateMobileNumber() {
    String mobileNumber = mobileNumberTextController.text.toString();
    if (mobileNumber.length == 10) {
      return true;
    } else {
      return false;
    }
  }

  void showErrorMessageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.warning,
                size: 40,
              ),
              Text(
                'Fill the given details',
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void showMobileNumberErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(
                Icons.warning,
                size: 40,
              ),
              const SizedBox(
                width: 50,
              ),
              Expanded(
                  child: Text(
                errorMessage,
                style: const TextStyle(fontSize: 20),
              )),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void proceedToAuthorization(bool confirmed) {
    if(confirmed){
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentAuthenticationView(mPinResult: mPinReceived),
        ),
      );
    }
  }

  void mPinReceived(String mPinData) {
    AppLog.i(tag, "mPin on callback: $mPinData");

    if (selectedHashResponse.status == "success") {
      dataPackRequest(mPinData);
    } else {
      AppLog.e("Data Pack View", "DataPackPackageResponse is null");
    }
  }

  void dataPackRequest(String mPin) {
    /*Navigator.pop(context);
    context.read<DataPackBloc>().add(
          DataPackPayEvent(
            serviceIdentifier: widget.services.uniqueIdentifier!,
            accountNumber: selectedAccount.accountNumber!,
            mobileNumber: mobileNumber,
            amount: selectedDataPackPackage.amount,
            mPin: mPin,
            resultMessage: selectedHashResponse.resultMessage,
            code: selectedDataPackPackage.code,
            category: selectedDataPackPackage.category,
            status: selectedHashResponse.status,
          ),
        );*/
  }
}
