import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/GenericInternet/GenericInternetDetailsView/GenericInternetDetailsItemView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/GenericInternet/GenericInternetDetailsView/GenericInternetPackgesView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetPojo.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetBloc.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackages.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class GenericInternetDetailsView extends StatefulWidget {
  final InternetPojo internetGenericPojo;
  const GenericInternetDetailsView({super.key, required this.internetGenericPojo});

  @override
  State<GenericInternetDetailsView> createState() => _GenericInternetDetailsViewState();
}

class _GenericInternetDetailsViewState extends State<GenericInternetDetailsView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<InternetRepository>(
              create: (context) => InternetRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<InternetBloc>(
                create: (context) => InternetBloc(
                  internetRepository: context.read<InternetRepository>(),
                ),
              ),
            ],
            child:  GenericInternetDetailsViews(internetGenericPojo: widget.internetGenericPojo,),
          ),
        ),
      ),
    );
  }
}
class GenericInternetDetailsViews extends StatefulWidget {
  final InternetPojo internetGenericPojo;
  const GenericInternetDetailsViews({super.key, required this.internetGenericPojo});

  @override
  State<GenericInternetDetailsViews> createState() => _GenericInternetDetailsViewsState();
}

class _GenericInternetDetailsViewsState extends State<GenericInternetDetailsViews> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  InternetGenericPackages? selectedInternetGenericPackages;
  String selectedPackage = "";
  bool isAmount = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is InternetPaymentSuccessState<DefaultResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                navigateToTxnSuccessView(response);
              });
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
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.internetGenericPojo.service?.service ?? ""),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Column(
              children: [
                Flexible(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    color: context.surfaceColor,
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: SingleChildScrollView(child: inputFormView()),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    final details = widget.internetGenericPojo.internetGenericPackagesDetails?.response;
    return Column(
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
        const SizedBox(height: halfPadding,),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: details?.length,
          itemBuilder: (BuildContext context, index) {
            return GenericInternetDetailsItemView(internetGenericKeyValue: details?[index],);
          },
        ),
        const SizedBox(height: halfPadding,),
        packagesField(),
        const SizedBox(height: halfPadding,),
        if (isAmount) ...[
          amountView(),
          const SizedBox(height: halfPadding),
        ],
        proceedBtn()
      ],
    );
  }
  Widget packagesField() {
    return Container(
      padding: const EdgeInsets.all(halfPadding),
      decoration: BoxDecoration(
        border: Border.all(
          color: Palette.grey,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return  GenericInternetPackgesView(
              internetGenericPackages: widget.internetGenericPojo.internetGenericPackagesDetails?.packages ?? [],
              didClickedOnPackages: packagesResult
            );
          }));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Package", style: smallTextStyle(Palette.textColor)),
            const SizedBox(height: halfPadding),
           Row(
             children: [
               (selectedPackage == "") ?
               Text("Select Packages", style: semiMediumTextStyle(Palette.primaryColor, true)) : Expanded(
                 child: Text(selectedPackage, style: semiMediumTextStyle
                   (Palette.primaryColor, true)),
               ),
                const Icon(Icons.arrow_drop_down, color: Palette.grey,),
             ],
           )
          ],
        ),
      ),
    );
  }
  void packagesResult(InternetGenericPackages packages) {
    setState(() {
      selectedInternetGenericPackages = packages;
      selectedPackage = packages.label ?? "";
      isAmount = true;
    });
  }
  Widget amountView() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(halfPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Amount"),
            Row(
              children: [
                const Text("Total Paying Amount:"),
                const SizedBox(width: extraHalfPadding,),
                Text("${context.localizations.npr} ${selectedInternetGenericPackages?.amount ?? ""}",
                  style: semiMediumTextStyle(Palette.textColor, false),),
              ],
            ),
          ],
        ),
      ),
    );
  }
  bool validateData() {
    if (selectedInternetGenericPackages == null) {
      Toastutils.showToast("Select Packages");
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () async {
           if (validateData()) {
             Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
             );
           }
        }
    );
  }
  void mPinAuthenticated(String mPin) {
    final addNewHashMap = Map<String, String>.from(widget.internetGenericPojo.internetGenericPackagesDetails?.hashMapedResponse ?? {});
    addNewHashMap["id"] = selectedInternetGenericPackages?.id ?? "";
    InternetPojo paymentPojo = InternetPojo(
      hashResponse: addNewHashMap,
    );
    context.read<InternetBloc>().add(RequestInternetPaymentEvent(
        serviceIdentifier: widget.internetGenericPojo.service?.uniqueIdentifier ?? "",
        username: widget.internetGenericPojo.userName ?? "",
        customerId: widget.internetGenericPojo.customerId ?? "",
        amount: selectedInternetGenericPackages?.amount ?? "",
        accountNumber: selectedAccount.accountNumber ?? "",
        mPin: mPin,
        internetGenericPojo: paymentPojo,
    ));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.internetGenericPojo.service?.service ?? "",
        context.localizations.transactionId: transId,
        'Service To': widget.internetGenericPojo.userName ?? "",
        context.localizations.amount: "${context.localizations.npr} ${selectedInternetGenericPackages?.amount ?? ""}",
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}

