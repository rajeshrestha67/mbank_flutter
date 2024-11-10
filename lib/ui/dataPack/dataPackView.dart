import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPayResponse.dart';
import 'package:mbank_app_flutter/network/repository/DataPackPayRepository.dart';
import 'package:mbank_app_flutter/network/repository/DataPackPackageRepository.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';
import 'package:mbank_app_flutter/ui/dataPack/bloc/dataPackPackageBloc/dataPackPackageBloc.dart';
import 'package:mbank_app_flutter/ui/dataPack/widget/dataPackPackageList.dart';
import '../../configs/Dimens.dart';
import '../../network/ErrorHandler.dart';
import '../../network/apiResponse/CategoryResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../network/apiResponse/dataPack/DataPackPackageResponse.dart';
import '../../network/base/ApiResponseState.dart';
import '../../support/ConfigConstants/AppConstants.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../../support/utils/extensions/AppLog.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../paymentAuthentication/PaymentAuthenticationView.dart';
import '../transactionSuccessView/TransactionSuccessView.dart';
import '../widgets/accounts/AccountSpinnerView.dart';
import 'bloc/dataPackPayBloc/dataPackPayBloc.dart';

class DataPackView extends StatelessWidget {
  final Services services;

  const DataPackView({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<DataPackPackageRepository>(
          create: (context) => DataPackPackageRepository(),
        ),
        RepositoryProvider<DataPackPayRepository>(
          create: (context) => DataPackPayRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<DataPackPackageBloc>(
            create: (context) => DataPackPackageBloc(
              dataPackPackageRepository:
                  context.read<DataPackPackageRepository>(),
            ),
          ),
          BlocProvider<DataPackPayBloc>(
            create: (context) => DataPackPayBloc(
              dataPackPayRepository: context.read<DataPackPayRepository>(),
            ),
          ),
        ],
        child: DataPackViewPage(
          services: services,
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

  List<Services> serviceDetailList = [];
  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;
  late Packages selectedDataPackPackage;

  String serviceIdentify = '';
  bool selectedAccountError = false;

  bool isSelectDataPack = false;
  bool isDataVisible = false;

  String mobileNumber = '';

  bool mobileNumberError = false;
  bool selectDataPackError = false;

  bool showAmountView = false;

  String dataPackDescription = '';
  String dataPackCode = '';
  String dataPackCategory = '';
  double amount = 0;
  String serviceName = '';
  String serviceIcon = '';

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

  /* bool mobileNumberTypes(String mobileNumberArgs) {
    AppLog.i("MobileTopUp", "Validating mobile number: $mobileNumberArgs");

    bool valid = false;
    AppLog.i(tag, jsonEncode(serviceDetailList));
    for (Services services in serviceDetailList) {
      try {
        List<String> prefixes = services.labelPrefix.toString().split(',');
        if (prefixes.isNotEmpty) {
          for (String prefix in prefixes) {
            if (mobileNumberArgs.startsWith(prefix)) {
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
  }*/

  void resetALl() {
    setState(() {
      mobileNumberController.clear();
      selectDataPackController.clear();
      isDataVisible = false;
      amount = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DataPackPayBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context,
                key: const ObjectKey("requesting Data Pack.."));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              DataPackPayResponse responseData = state.data;
              String message = responseData.message ?? "";
              String transId = responseData.transactionIdentifier ?? "";

              Map<String, String> data = {
                "Service :": "${widget.services.service}",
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
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onBackground,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  dataPackHeader(),
                  dataPackBody(),
                  selectedPackageDetails(),
                ],
              ),
            ),
            const SizedBox(height: 32),
            buttons(),
          ],
        ),
      ),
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
                child: Expanded(
                  child: TextField(
                    focusNode: mobileNumberFocusNode,
                    controller: mobileNumberController,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    onChanged: (value) {
                      mobileNumberError = false;
                      setState(() {
                        mobileNumber = value;
                        serviceIcon = "";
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
                      errorText:
                          mobileNumberError ? "Invalid mobile number" : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  AppLog.i("Data pack ",
                      "Button clicked ${customerDetails?.mobileNumber}");
                  setState(() {
                    mobileNumber = customerDetails!.mobileNumber;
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

  void onDataPackSelected(Packages package, int categoryIndex) {
    setState(() {
      if (package != null) {
        selectedDataPackPackage = package;
        isSelectDataPack = true;
        selectDataPackController.text = selectedDataPackPackage.name.toString();
        dataPackDescription = selectedDataPackPackage.description.toString();
        amount = selectedDataPackPackage.amount!.toDouble();
        dataPackCode = selectedDataPackPackage.code!.toString();
        dataPackCategory = selectedDataPackPackage.category!.toString();
        isDataVisible = true;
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
          const SizedBox(height: 5),
          TextField(
            onTap: () {
              context.read<DataPackPackageBloc>().add(
                    FetchDataPackPackage(
                      serviceIdentifier: widget.services.uniqueIdentifier!,
                    ),
                  );
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => DataPackPackageList(
                      dataPackCallBack: onDataPackSelected,
                      serviceIdentifier: widget.services.uniqueIdentifier!,
                    ),
                  ),
                );
              });
            },
            focusNode: selectDataPackFocusNode,
            controller: selectDataPackController,
            readOnly: true,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              filled: true,
              // fillColor: Palette.editTextBgColor,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: getBorderColor(), width: 0.6),
                borderRadius: BorderRadius.circular(20.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: getBorderColor(), width: 1),
                borderRadius: BorderRadius.circular(12.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: getBorderColor(), width: 1),
                borderRadius: BorderRadius.circular(12.0),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 10.0,
                horizontal: 15.0,
              ),
              errorText: selectDataPackError ? "Invalid Data Pack" : null,
            ),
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
            child: Text(dataPackDescription),
          ),
          const SizedBox(height: 8),
          const Text('Amount:'),
          Text(amount.toString()),
          const SizedBox(height: 8),
          Visibility(
            visible: isDataVisible,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment Amount:'),
                Text(amount.toString()),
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
          child: const CustomProceedButton(titleName: "Proceed"),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            resetALl();
          },
          child: Padding(
            padding: const EdgeInsets.only(
                left: 10.0, right: 10.0, top: 10.0, bottom: 10),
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
            padding: const EdgeInsets.only(
                left: 10.0, right: 10.0, top: 10.0, bottom: 10),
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

/*  void showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return BlocBuilder<DataPackPayBloc, ApiResponseState>(
          builder: (context, state) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              contentPadding: const EdgeInsets.all(20),
              content: Column(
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
                  // Account Number
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Account Number",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(selectedAccount.accountNumber!.toString()),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Mobile Number
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Mobile Number",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(mobileNumberController.text),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Data Package
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Data Package",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(
                        width: 50,
                      ),
                      Expanded(child: Text(dataPackDescription)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Amount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Amount",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(amount.toString()),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Remarks
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Remarks",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('${widget.services.service}'),
                    ],
                  ),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  child:
                      const Text("Cancel", style: TextStyle(color: Colors.red)),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                TextButton(
                  child: const Text("Proceed",
                      style: TextStyle(color: Colors.green)),
                  onPressed: () {
                    if (validateInputFields()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PaymentAuthenticationView(mPin: mPinReceived),
                        ),
                      );
                      AppLog.d("Data Pack View", "Proceed");
                    }
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }*/
  void showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          contentPadding: const EdgeInsets.all(20),
          content: SingleChildScrollView( // Added to ensure content fits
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
  Widget proceedBtn(){
    // return BlocBuilder<DataPackPayBloc, ApiResponseState>(builder: (context, state){
      return TextButton(
        child:
        const Text("Proceed", style: TextStyle(color: Colors.green)),
        onPressed: () {
          if (validateInputFields()) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    PaymentAuthenticationView(mPin: mPinReceived),
              ),
            );
            AppLog.d("Data Pack View", "Proceed to payment");
          }
          Navigator.of(context).pop();
        },
      );
    // });
  }

  Widget _buildDialogContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDialogRow("Account Number", selectedAccount.accountNumber?.toString() ?? ""),
        const SizedBox(height: 10),
        _buildDialogRow("Mobile Number", mobileNumberController.text),
        const SizedBox(height: 10),
        _buildDialogRow("Data Package", dataPackDescription),
        const SizedBox(height: 10),
        _buildDialogRow("Amount", amount.toString()),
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

  void mPinReceived(String mPinData) {
    AppLog.i(tag, "mPin on callback: $mPinData");
    BlocListener<DataPackPackageBloc, ApiResponseState>(listener: (context, state){
      if(state.status == Status.loading){
        const CircularProgressIndicator();
      }else if(state.status == Status.completed){
        dataPackRequest(mPinData, state.data);
      }else if(state.status == Status.error){
        Text("SomTHing went wrong ${state.message}");
      }
    });
  }

  void dataPackRequest(String mPin, DataPackPackageResponse dataPackPackageResponse) {
    context.read<DataPackPayBloc>().add(
          FetchDataPackPayDetails(
            serviceIdentifier: widget.services.uniqueIdentifier!,
            accountNumber: selectedAccount.accountNumber!,
            mobileNumber: mobileNumber,
            amount: amount,
            mPin: mPin,
            resultMessage:
                dataPackPackageResponse.details!.hashResponse!.resultMessage,
            // resultMessage: "Data Inquiry Successful",
            code: dataPackCode,
            category: dataPackCategory,
            status: dataPackPackageResponse.details!.hashResponse!.status,
            // status: "success",
          ),
        );
  }
}
