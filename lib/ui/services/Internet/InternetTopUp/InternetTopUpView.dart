import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MobileTopUpRepository.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferLoadOptionalAmountItemView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataView.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetTopUp/InternetTopUpPriceRangeItemView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/bloc/TopUpBloc.dart';
import 'package:mbank_app_flutter/ui/services/topUp/bloc/TopUpEvent.dart';
import 'package:mbank_app_flutter/ui/services/topUp/bloc/TopUpState.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class InternetTopUpView extends StatelessWidget {
  final Services service;
  const InternetTopUpView({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<MobileTopUpRepository>(
              create: (context) => MobileTopUpRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<TopUpBloc>(
                create: (context) => TopUpBloc(
                  mobileTopUpRepository: context.read<MobileTopUpRepository>(),
                ),
              ),
            ],
            child:  InternetTopUpViews(service: service),
          ),
        ),
      ),
    );
  }
}

class InternetTopUpViews extends StatefulWidget {
  final Services service;
  const InternetTopUpViews({super.key, required this.service});

  @override
  State<InternetTopUpViews> createState() => _InternetTopUpViewsState();
}

class _InternetTopUpViewsState extends State<InternetTopUpViews> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final userNameKey = GlobalKey<FormFieldState>();
  bool userNameError = false;
  final amountKey = GlobalKey<FormFieldState>();
  bool amountError = false;
  late AccountDetail selectedAccount;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TopUpBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is TopUpPaymentSuccessState) {
            LoadingDialog.hide(context);
            TopUpResponse responseData = state.data;
            navigateToTxnSuccessView(responseData);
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
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.service.service),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    color: context.surfaceColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: inputFormView(),
                    ),
                  ),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          internetForm(),
        ],
      ),
    );
  }
  Widget internetForm(){
    final priceRange = widget.service.priceRange?.split(",").length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        accountView(),
        const SizedBox(height: halfPadding),
        userNameField(),
        const SizedBox(height: halfPadding),
        amountField(),
        const SizedBox(height: halfPadding),
        loadPriceRangeAmount(),
        const SizedBox(height: halfPadding),
        proceedBtn(),
      ],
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
  Widget userNameField() {
    return AppTextField(
      label: widget.service.labelName ?? "",
      keyboardType: TextInputType.text,
      controller: userNameController,
      maxLines: 1,
      hasError: userNameError,
      formFieldKey: userNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter ${widget.service.labelName ?? ""}";
        }
        return null;
      },
    );
  }
  Widget amountField() {
    return AppTextField(
      label: "Amount",
      keyboardType: TextInputType.number,
      controller: amountController,
      maxLines: 1,
      hasError: amountError,
      formFieldKey: amountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Amount}";
        }
        return null;
      },
    );
  }
  Widget loadPriceRangeAmount() {
    final rawPriceRange = widget.service.priceRange;
    final priceRange = (rawPriceRange?.isNotEmpty ?? false) ? rawPriceRange!.split(",") : [];

    return priceRange.isEmpty
        ? const SizedBox.shrink()
        : SizedBox(
      height: 40,
      child: ListView.builder(
        itemCount: priceRange.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          final price = priceRange[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                amountController.text = price.toString();
              });
            },
            child: InternetTopUpPriceRangeItemView(priceRange: price),
          );
        },
      ),
    );
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          Map<String, String> data = {
            context.localizations.service: "${widget.service.service}",
            context.localizations.accountNo: selectedAccount.mainCode ?? "",
            context.localizations.mobileNumber: userNameController.text,
            context.localizations.amount: "${context.localizations.npr} ${amountController.text}",
          };
          final String message = context.localizations.doYouWantToContinue;
          navigateToPage(
              context,
              ConfirmView(
                key: const ObjectKey("Confirm data"),
                title: "Confirmation",
                message: message,
                data: data,
                confirmed: proceedToAuthorization,
              ));
        }
      },
    );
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
      context.read<TopUpBloc>().add(TopupRequest(
        servicesIdentifier: widget.service.uniqueIdentifier ?? "",
        amount: amountController.text.toString(),
        mobileNumber: userNameController.text.toString(),
        accountNumber: selectedAccount.accountNumber ?? "",
        mPin: mPin,
      ));
    }
  }
  void navigateToTxnSuccessView(TopUpResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.service.service ?? "",
        context.localizations.transactionId: transId,
        'Service To': userNameController.text,
        context.localizations.amount: "${context.localizations.npr} ${amountController.text}",
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}

