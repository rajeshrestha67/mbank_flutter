import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmDataView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionView.dart';
import 'package:mbank_app_flutter/ui/services/ContactPickerService/ContactPickerService.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/LandlineBloc.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/LandlineEvent.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/LandlineState.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/Repository/LandlineRepository.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

import '../../../network/apiResponse/RecentTransactionApiResponse.dart';

class LandlineTopUpView extends StatefulWidget {
  final Services services;
  const LandlineTopUpView({Key? key, required this.services}) : super(key: key);

  @override
  State<LandlineTopUpView> createState() => _LandlineTopUpViewState();
}

class _LandlineTopUpViewState extends State<LandlineTopUpView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<LandlineTopUpRepository>(
                  create: (context) => LandlineTopUpRepository()
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<LandlineTopUpBloc>(
                  create: (context) => LandlineTopUpBloc(
                    landlineTopUpRepository: context.read<LandlineTopUpRepository>(),
                  ),
                )
              ],
              child:LandlineTopViews(services: widget.services,),
            )
        ),
      ),
    );
  }
}
class LandlineTopViews extends StatefulWidget {
  final Services services;
  const LandlineTopViews({Key? key, required this.services}) : super(key: key);

  @override
  State<LandlineTopViews> createState() => _LandlineTopViewsState();
}

class _LandlineTopViewsState extends State<LandlineTopViews> {
  late AppLocalizations localizations;
  late Services services;
  late AccountDetail selectedAccount;

  TextEditingController numberController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final numberKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();

  bool numberError = false;
  bool amountError = false;
  bool selectedAccountError = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    services = widget.services;
  }
  void dispose() {
    // Step 2: Dispose of the TextEditingController
    numberController.dispose();
    amountController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<LandlineTopUpBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is LandLineTopUpApiSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null){
              navigateToSuccesView(response);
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
                  SizedBox(height: halfMargin,),
                  RecentTransactionView(
                    recentTransactionPojo: RecentTransactionPojo(
                        serviceOf: "SERVICE",
                        associatedId: services.id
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
  Widget inputFormView() {

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccountSpinnerView(
            onAccountSelected: (AccountDetail accountDetails) {
              //setState(() {
              selectedAccount = accountDetails;
              selectedAccountError = false;
              //});
            },
          ),
          const SizedBox(height: margin),
          Row(
            children: [
              Expanded(child: phoneNumberField()),
              const SizedBox(width: margin),
              GestureDetector(
                onTap: () async {
                  final ContactPickerService _contactPickerService = ContactPickerService(localizations: localizations);
                  final selectedNumber = await _contactPickerService.pickContact();
                  if (selectedNumber != null) {
                    _onNumberSelected(selectedNumber);
                  } else {
                    Toastutils.showToast(localizations.nophonenumberavailable);
                  }
                },
                child: Container(
                  height: 48,
                  width: 45,
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(8))),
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
              )
            ],
          ),
          const SizedBox(height: margin),
          amountField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }
  void _onNumberSelected(String selectedNumber) {
    setState(() {
      this.numberController.text = selectedNumber;
    });
  }

  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          Map<String, String> data = {
            localizations.service: "${services.service}",
            localizations.accountNo: selectedAccount.mainCode!,
            localizations.mobileNumber: numberController.text,
            localizations.amount:
            "${localizations.currency} ${amountController.text}",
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
                  title: (services.service != null)
                      ? services.service!
                      : "",
                  data: data,
                  confirmed: proceed,
                ),
              );
            },
          );
        }
      },
      // ),
    );
  }
  void proceed(bool confirmed) {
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
    context.read<LandlineTopUpBloc>().add(LandlineTopupRequest(
      servicesIdentifier: services.uniqueIdentifier.toString(),
      amount: amountController.text,
      mobileNumber: numberController.text,
      accountNumber: selectedAccount.accountNumber!,
      mPin: mPin,
    ));
  }
  void navigateToSuccesView(DefaultResponse response) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = response.message ?? "";
      String transId = response.transactionIdentifier ?? "";
      Map<String, String> data = {
        'Transaction Id': transId,
        'Service Name': services.service ?? "",
        'Service To': numberController.text,
        'Amount': amountController.text,
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  void recentItem(RecentTransactionDetails item) {
    setState(() {
      numberController.text = item.serviceTo.toString();
      amountController.text = item.amount.toString();
    });
  }
  Widget phoneNumberField() {
    return AppTextField(
      label:services.labelName ?? "Phone Number",
      keyboardType: TextInputType.number,
      controller: numberController,
      maxLines: 1,
      hasError: numberError,
      formFieldKey: numberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter ${services.labelName}";
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  Widget amountField() {
    return AppTextField(
      label:localizations.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      maxLines: 1,
      hasError: amountError,
      formFieldKey: amountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
}
