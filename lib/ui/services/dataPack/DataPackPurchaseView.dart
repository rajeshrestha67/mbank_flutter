import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/bloc/dataPackPackageBloc/dataPackBloc.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackHashResponse.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackPackages.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackPayResponse.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';
import 'repository/DataPackRepository.dart';

class DataPackPurchaseView extends StatefulWidget {
  final Services services;
  final DataPackPackages dataPackPackage;
  final DataPackHashResponse dataPackHashResponse;

  const DataPackPurchaseView({super.key, required this.services, required this.dataPackPackage, required this.dataPackHashResponse});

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
            RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<DataPackBloc>(
                create: (context) => DataPackBloc(dataPackRepository: context.read<DataPackRepository>()),
              ),
              BlocProvider<CustomerDetailBloc>(
                  create: (context) =>
                      CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())..add(FetchCustomerDetailFromDBEvent()))
            ],
            child: DataPackViewPage(
              services: widget.services,
              dataPackPackage: widget.dataPackPackage,
              dataPackHashResponse: widget.dataPackHashResponse,
            ),
          ),
        ),
      ),
    );
  }
}

class DataPackViewPage extends StatefulWidget {
  final Services services;
  final DataPackPackages dataPackPackage;
  final DataPackHashResponse dataPackHashResponse;

  const DataPackViewPage({super.key, required this.services, required this.dataPackPackage, required this.dataPackHashResponse});

  @override
  State<DataPackViewPage> createState() => _DataPackViewPageState();
}

class _DataPackViewPageState extends State<DataPackViewPage> {
  String tag = "Data Pack View";

  late AccountDetail selectedAccount;
  CustomerDetails? customerDetails;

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
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DataPackBloc, GlobalApiResponseState>(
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
                    "Transaction Id": transId,
                    "Service": "${widget.services.service}",
                    "Package": "${widget.dataPackPackage.name}",
                    "Amount": "${context.localizations.currency} ${widget.dataPackPackage.amount}",
                  };

                  Navigator.push(context, MaterialPageRoute(builder: (context) {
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
                break;
            }
          },
        ),
        customerDetailBlocListener(),
      ],
      child: inputFormField(),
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
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AccountSpinnerView(
                      onAccountSelected: (AccountDetail accountDetails) {
                        selectedAccount = accountDetails;
                      },
                    ),
                    const SizedBox(height: margin),
                    selectedPackageDetails(),
                    const SizedBox(height: margin),
                    mobileNumberFieldAndContactView(),
                    const SizedBox(height: margin),
                    proceedBtn(),
                  ],
                ),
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
          if (validateData()) {
            showConfirmView();
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }

  void showConfirmView() {
    Map<String, String> data = {
      "Account Number": selectedAccount.accountNumber ?? "",
      "Service Name": widget.services.service ?? "",
      "Package": widget.dataPackPackage.name ?? "",
      "Amount": "${context.localizations.currency} ${widget.dataPackPackage.amount}",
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
            Expanded(child: mobileNumberField()),
            const SizedBox(width: 5),
            selfMobileNumberIcon(),
          ],
        ),
      ],
    );
  }

  Widget mobileNumberField() {
    return AppTextField(
      label: context.localizations.mobileNumber,
      keyboardType: TextInputType.number,
      controller: mobileNumberTextController,
      maxLines: 1,
      formFieldKey: mobileNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.mobileNumberIsRequired;
        }
        return null;
      },
    );
  }

  Widget selfMobileNumberIcon() {
    return GestureDetector(
      onTap: () {
        setState(() {
          mobileNumberTextController.text = customerDetails?.mobileNumber ?? "";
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

  Widget selectedPackageDetails() {
    return Card(
      color: Palette.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Package Name", style: regularTextStyle(Palette.textColor, false)),
                Expanded(
                  child: Text(textAlign: TextAlign.right, widget.dataPackPackage.name ?? "", style: regularTextStyle(Palette.textColorBlack, true)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(context.localizations.amount, style: regularTextStyle(Palette.textColor, false)),
                const SizedBox(height: halfPadding),
                Text("${context.localizations.currency} ${widget.dataPackPackage.amount}", style: regularTextStyle(Palette.textColorBlack, true)),
              ],
            ),
          ],
        ),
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

  void proceedToAuthorization(bool confirmed) {
    if (confirmed) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentAuthenticationView(mPinResult: mPinReceived),
        ),
      );
    }
  }

  void mPinReceived(String mPin) {
    context.read<DataPackBloc>().add(
          DataPackPayEvent(
            serviceIdentifier: widget.services.uniqueIdentifier!,
            accountNumber: selectedAccount.accountNumber!,
            mobileNumber: mobileNumberTextController.text.toString(),
            amount: widget.dataPackPackage.amount ?? 0.0,
            code: widget.dataPackPackage.code ?? "",
            category: widget.dataPackPackage.category ?? "",
            mPin: mPin,
            hashResponse: widget.dataPackHashResponse,
          ),
        );
  }
}
