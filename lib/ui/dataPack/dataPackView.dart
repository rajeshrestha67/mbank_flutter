import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPayResponse.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/dataPack/widget/dataPackPackageList.dart';
import 'package:mbank_app_flutter/ui/widgets/CustomFormField.dart';
import '../../configs/Dimens.dart';
import '../../network/ErrorHandler.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../network/apiResponse/dataPack/DataPackPackageResponseDetailsHashResponse.dart';
import '../../network/apiResponse/dataPack/DataPackPackageResponseDetailsPackages.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/DataPackRepository.dart';
import '../../support/utils/SharedPreferenceManager.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../../support/utils/extensions/AppLog.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import '../transactionSuccessView/TransactionSuccessView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';
import 'bloc/dataPackPackageBloc/dataPackBloc.dart';

class DataPackView extends StatefulWidget {
  final Services services;

  const DataPackView({super.key, required this.services});

  @override
  State<DataPackView> createState() => _DataPackViewState();
}

class _DataPackViewState extends State<DataPackView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<DataPackRepository>(
              create: (context) => DataPackRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<DataPackBloc>(
                create: (context) => DataPackBloc(
                  dataPackRepository: context.read<DataPackRepository>(),
                ),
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
  DataPackPackageResponseDetailsPackages selectedDataPackPackage =
      DataPackPackageResponseDetailsPackages();
  DataPackPackageResponseDetailsHashResponse selectedHashResponse =
      DataPackPackageResponseDetailsHashResponse();

  bool selectedAccountError = false;

  bool isSelectDataPack = false;
  bool isDataVisible = false;

  String mobileNumber = '';

  bool mobileNumberError = false;
  bool selectDataPackError = false;

  bool showAmountView = false;

  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController selectDataPackController = TextEditingController();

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
    // TODO: implement initState
    super.initState();
    getCustomerDetails();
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

  void resetALl() {
    setState(() {
      mobileNumberController.clear();
      selectDataPackController.clear();
      isDataVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.services.service),
        Padding(
          padding: const EdgeInsets.only(
              top: curvedToolbarBottomMargin,
              left: padding,
              right: padding),
          child:  BlocListener<DataPackBloc, ApiResponseState>(
            listener: (context, state) {
              switch (state.status) {
                case Status.loading:
                  LoadingDialog.show(
                    context,
                    key: const ObjectKey("requesting Data Pack.."),
                  );
                  break;

                case Status.completed:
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

                case Status.error:
                  LoadingDialog.hide(context);
                  Toastutils.showToast(state.exception.message);
                  ErrorHandler.handleError(state.exception);
                  break;

                default:
                  LoadingDialog.hide(context);
                  break;
              }
            },
            child: Container(
              height: MediaQuery.of(context).size.height,
              child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // dataPackHeader(),
                          dataPackBody(),
                          selectedPackageDetails(),
                        ],
                      ),
                      const SizedBox(height: 32),
                      buttons(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget dataPackHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'assets/images/img_mbank_logo.png',
              height: 40,
            ),
            Text(
              "${widget.services.service}\nPayment Details",
              style: const TextStyle(color: Palette.white, fontSize: 17),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.info),
              color: Colors.white38,
            ),
          ],
        ),
      ),
    );
  }

  Widget dataPackBody() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccountSpinnerView(
            onAccountSelected: (AccountDetail accountDetails) {
              // setState(() {
              selectedAccount = accountDetails;
              selectedAccountError = false;
              // });
            },
          ),
          const SizedBox(height: 16),
          inputField()
        ],
      ),
    );
  }

  Widget inputField() {
    return Column(
      children: [
        mobileNumberField(),
        const SizedBox(
          height: 8.0,
        ),
        selectDataPack(),
      ],
    );
  }

  Widget mobileNumberField() {
    mobileNumberController.text = mobileNumber;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.mobileNumber),
          const SizedBox(height: 5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: CustomFormField(
                  controller: mobileNumberController,
                  labelText: "",
                  focusNode: mobileNumberFocusNode,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  AppLog.i("Data pack ",
                      "Button clicked ${customerDetails?.mobileNumber}");
                  setState(() {
                    mobileNumber = customerDetails?.mobileNumber ?? '';
                    mobileNumberController.text = mobileNumber;
                    // mobileNumberTypes(mobileNumberController.text);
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
                      'assets/icons/ic_new_phonebook.png',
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

  void onDataPackSelected(
      DataPackPackageResponseDetailsPackages package, int categoryIndex) {
    setState(() {
      if (package != null) {
        selectedDataPackPackage = package;
        isSelectDataPack = true;
        selectDataPackController.text = selectedDataPackPackage.name.toString();
        isDataVisible = true;
      }
    });
  }

  void onHashResponse(DataPackPackageResponseDetailsHashResponse hashResponse) {
    setState(() {
      if (hashResponse != null) {
        selectedHashResponse = hashResponse;
      }
    });
  }

  Widget selectDataPack() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select Package"),
          CustomFormField(
            controller: selectDataPackController,
            labelText: "",
            focusNode: selectDataPackFocusNode,
            readOnly: true,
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
          ),
        ],
      ),
    );
  }

  Widget selectedPackageDetails() {
    return Padding(
      padding:
          const EdgeInsets.only(left: doublePadding, bottom: doublePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: isDataVisible,
            child: Text(selectedDataPackPackage.description.toString()),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          Visibility(
            visible: isDataVisible,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment Amount:'),
                Text(selectedDataPackPackage.amount.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buttons() {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            if (mobileNumberController.text.isNotEmpty &&
                selectDataPackController.text.isNotEmpty) {
              if (mobileNumberController.text.length != 10 ||
                  !mobileNumberController.text.startsWith("98")) {
                showMobileNumberErrorDialog(
                    'Please enter a valid mobile number');
              } else {
                showConfirmationDialog();
              }
            } else {
              showErrorMessageDialog();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                color: Theme.of(context).colorScheme.primary,
                border: Border.all(color: Palette.primaryColor),
              ),
              child: const Center(
                child: Text(
                  'Submit',
                  style: TextStyle(color: Palette.black, fontSize: 18),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            resetALl();
          },
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                color: Palette.white,
                border: Border.all(color: Palette.primaryColor),
              ),
              child: const Center(
                child: Text(
                  'Cancel',
                  style: TextStyle(color: Palette.black, fontSize: 18),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                color: Palette.white,
                border: Border.all(color: Palette.primaryColor),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  children: [
                    const Icon(Icons.star),
                    const SizedBox(
                      width: 120,
                    ),
                    Center(
                      child: Text(
                        'Add To Favorites',
                        style: TextStyle(
                            color: Palette.primaryColor, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  bool validateMobileNumber() {
    String mobileNumber = mobileNumberController.text.toString();
    if (mobileNumber.length == 10) {
      return true;
    } else {
      return false;
    }
  }

  bool validateSelectDataPack() {
    String selectDataPack = selectDataPackController.text.toString();
    if (selectDataPack.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  bool validateInputFields() {
    setState(() {
      mobileNumberError = !validateMobileNumber();
      selectDataPackError = !validateSelectDataPack();
    });

    if (!mobileNumberError &&
            !selectDataPackError /* &&
        selectedAccount != null &&
        !selectedAccountError*/
        ) {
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

  void showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          contentPadding: const EdgeInsets.all(20),
          content: SingleChildScrollView(
            // Added to ensure content fits
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: padding),
                  child: Image.asset(
                    'assets/images/img_mbank_logo.png',
                    height: 40,
                  ),
                ),
                const SizedBox(height: 20),
                _buildDialogContent(), // Extracted method for clarity
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text("Cancel", style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            proceedBtn(),
          ],
        );
      },
    );
  }

  Widget _buildDialogContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDialogRow(
            "Account Number", selectedAccount.accountNumber?.toString() ?? ""),
        const SizedBox(height: 10),
        _buildDialogRow("Mobile Number", mobileNumberController.text),
        const SizedBox(height: 10),
        _buildDialogRow(
            "Data Package", selectedDataPackPackage.description.toString()),
        const SizedBox(height: 10),
        _buildDialogRow("Remarks", "${widget.services.service}"),
      ],
    );
  }

  Widget _buildDialogRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(
          child: Text(value, textAlign: TextAlign.right),
        ),
      ],
    );
  }

  Widget proceedBtn() {
    return TextButton(
      child: const Text("Proceed", style: TextStyle(color: Colors.green)),
      onPressed: () {
        if (validateInputFields()) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PaymentAuthenticationView(mPinResult: mPinReceived),
            ),
          );
        }
      },
    );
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
    Navigator.pop(context);
    context.read<DataPackBloc>().add(
          FetchDataPackPayDetails(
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
        );
  }
}
