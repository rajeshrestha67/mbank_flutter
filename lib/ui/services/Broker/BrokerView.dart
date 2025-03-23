import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionView.dart';
import 'package:mbank_app_flutter/ui/services/Broker/Model/BrokerListResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerBloc.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerEvent.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerState.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/reposiotry/BrokerRepository.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class BrokerView extends StatefulWidget {
  final Services services;
  const BrokerView({super.key, required this.services});

  @override
  State<BrokerView> createState() => _BrokerViewState();
}

class _BrokerViewState extends State<BrokerView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<BrokerPaymentRepository>(
                  create: (context) => BrokerPaymentRepository()
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<BrokerPaymentBloc>(
                  create: (context) => BrokerPaymentBloc(
                    brokerPaymentRepository: context.read<BrokerPaymentRepository>(),
                  ),
                )
              ],
              child:BrokerViews(services: widget.services,),
            )
        ),
      ),
    );
  }
}
class BrokerViews extends StatefulWidget {
  final Services services;
  const BrokerViews({super.key, required this.services});

  @override
  State<BrokerViews> createState() => _BrokerViewsState();
}

class _BrokerViewsState extends State<BrokerViews> {
  TextEditingController clientNameController = TextEditingController();
  TextEditingController clientIdController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  bool clientNameError = false;
  final clientNameKey = GlobalKey<FormFieldState>();

  bool clientIdError = false;
  final clientIdKey = GlobalKey<FormFieldState>();

  bool mobileNumberError = false;
  final mobileNumberKey = GlobalKey<FormFieldState>();

  bool amountError = false;
  final amountKey = GlobalKey<FormFieldState>();

  bool remarksError = false;
  final remarksKey = GlobalKey<FormFieldState>();

  late Services services;
  final formKey = GlobalKey<FormState>();

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  String serviceCharge = "0";

  BrokerListResponseDetails? selectedBrokerList;

  @override
  void initState() {
    super.initState();
    services = widget.services;
  }

  Widget build(BuildContext context) {
    return BlocListener<BrokerPaymentBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is BrokerPaymentApiSuccessState<DefaultResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null){
              successfullView(response);
            }
          }else if (state is BrokerServiceChargeApiSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null){
              // setState(() {
                serviceCharge = response.doubleDetails.toString();
              // });
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: formView(),
    );
  }
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: services.service),
        Padding(
          padding:
          const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: SingleChildScrollView(child: inputFormView()),
                    ),
                  ),
                  // SizedBox(height: halfMargin,),
                  // RecentTransactionView(
                  //   recentTransactionPojo: RecentTransactionPojo(
                  //       serviceOf: "SERVICE",
                  //       categoryId: services.id,
                  //       associatedId: services.id
                  //   ),
                  //   recentTransactionItem: recentItem,
                  // )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(height: margin),
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
            selectedAccountError = false;
          }),
          const SizedBox(height: margin),
          selectBrokerNameView(),
          const SizedBox(height: margin),
          clinetNameField(),
          const SizedBox(height: margin),
          clinetIdField(),
          const SizedBox(height: margin),
          mobileNumberField(),
          const SizedBox(height: margin),
          amountField(),
          const SizedBox(height: margin),
          remarksField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget proceedBtn() {
    return AppButton(
      text:  context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          showConfirmView();
        }
      },
    );
  }
  void showConfirmView() {
    Map<String, String> data = {
      "Service Name": services.service ?? "",
      "Account Number": selectedAccount.mainCode ?? "",
      "Broker Name": selectedBrokerList?.name ?? "",
      "Client name": clientNameController.text ?? "",
      "Client Id": clientIdController.text ?? "",
      "Mobile Number": mobileNumberController.text ?? "",
      "Amount":"${context.localizations.currency} ${amountController.text.toString()}",
      'Charge': "${context.localizations.currency} ${serviceCharge}",
      "Remarks": remarksController.text.toString()
    };
    final String message = context.localizations.doYouWantToContinue;
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return ConfirmView(
        key: const ObjectKey("Confirm data"),
        title: "Confirmation",
        message: message,
        data: data,
        confirmed: proceedToAuthorization,
      );
    }));
  }
  void proceedToAuthorization(bool confirmed) {
    if (confirmed) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
    }
  }
  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      context.read<BrokerPaymentBloc>().add(BrokerViewEventRequest(
          brokerCode: selectedBrokerList?.code ?? "",
          clientName: clientNameController.text ?? "",
          clientId: clientIdController.text ?? "",
          mobileNumber: mobileNumberController.text ?? "",
          remarks: remarksController.text ?? "",
          accountNumber: selectedAccount.accountNumber ?? "",
          amount: amountController.text ?? "",
          charge: serviceCharge ?? "",
          mPin: mPin));
    }
  }
  void successfullView(DefaultResponse responseData){
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.detail_TransactionIdentifier ?? "";
      Map<String, String> data = {
        'Transaction Id': transId,
        'Service Name': "${services.service}",
        'Broker Name':selectedBrokerList?.name ?? "",
        'Clinet Name': clientNameController.text.toString(),
        'Service To': clientIdController.text.toString(),
        'Amount': "${context.localizations.currency} ${amountController.text.toString()}",
        'Remarks': remarksController.text.toString()
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
  bool validateData() {
    if (selectedBrokerList == null) {
      Toastutils.showToast("Please ${context.localizations.selectBroker}");
      return false;
    }
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  void recentItem(RecentTransactionDetails item) {
    setState(() {
      clientNameController.text = item.serviceTo.toString();
    });
  }
  Widget selectBrokerNameView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return BlocProvider(
                    create: (context) => GenericSearchListBloc<BrokerListResponseDetails>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => BrokerListResponseDetails.fromJson(json)
                      ), // Provide your repository here
                    )..add(BrokerListFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<BrokerListResponseDetails>(
                      onItemSelected: (item) {
                        selectCounterDetailsResult(item);
                      },
                      listType: context.localizations.selectBroker,
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedBrokerList?.name ?? context.localizations.selectBroker),
        ),
      ],
    );
  }
  void selectCounterDetailsResult(BrokerListResponseDetails brokerDetails) {
    setState(() {
      this.selectedBrokerList = brokerDetails;
    });
  }
  Widget clinetNameField() {
    return AppTextField(
      label:context.localizations.clientName,
      keyboardType: TextInputType.text,
      controller: clientNameController,
      maxLines: 1,
      hasError: clientNameError,
      formFieldKey: clientNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.clientName;
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  Widget clinetIdField() {
    return AppTextField(
      label:context.localizations.clientId,
      keyboardType: TextInputType.text,
      controller: clientIdController,
      maxLines: 1,
      hasError: clientIdError,
      formFieldKey: clientIdKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.clientId;
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  Widget mobileNumberField() {
    return AppTextField(
      label:context.localizations.enterMobileNumber,
      keyboardType: TextInputType.number,
      controller: mobileNumberController,
      maxLines: 1,
      hasError: mobileNumberError,
      formFieldKey: mobileNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.enterMobileNumber;
        }
        return null;
      },
      inputFormatters: [
        LengthLimitingTextInputFormatter(10), // Limit input to 10 digits
        FilteringTextInputFormatter.digitsOnly, // Allow only digits
      ],
    );
  }
  Widget amountField() {
    return AppTextField(
      label:context.localizations.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      maxLines: 1,
      hasError: amountError,
      formFieldKey: amountKey,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.amountIsRequired;
        }
        return null;
      },
      onChanged: (value) {
        amountError = false;
        if (amountController.text.isNotEmpty) {
          context.read<BrokerPaymentBloc>().add(BrokerServiceChargeEventRequest(amount: amountController.text.toString(),code:
          selectedBrokerList?.code ?? "", showLoading: false));
        }
      },
    );
  }
  Widget remarksField() {
    return AppTextField(
      label:context.localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 2,
      hasError: remarksError,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.remarks;
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
}
