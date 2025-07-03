import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/constants/CategoryServiceConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/TrafficPaymentItemViews.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGeneralView/GeneralInternetPackgesView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetBloc.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackages.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetPojo.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class InternetGeneralDetailsView extends StatelessWidget {
  final InternetPojo internetPojo;
  const InternetGeneralDetailsView({super.key, required this.internetPojo});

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
            child:  InternetGeneralDetailsViews(internetPojo: internetPojo,),
          ),
        ),
      ),
    );
  }
}
class InternetGeneralDetailsViews extends StatefulWidget {
  final InternetPojo internetPojo;
  const InternetGeneralDetailsViews({super.key, required this.internetPojo});

  @override
  State<InternetGeneralDetailsViews> createState() => _InternetGeneralDetailsViewsState();
}

class _InternetGeneralDetailsViewsState extends State<InternetGeneralDetailsViews> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  InternetGeneralPackages? selectedInternetGeneralPackages;
  String selectedPackage = "";
  bool isAmount = false;
  double? amount;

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
        CurvedToolBar(titleName:  widget.internetPojo.service?.service ?? ""),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Column(
              children: [
                Flexible(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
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
    final details = widget.internetPojo.internetGeneralPackagesDetails?.hashResponse;
    Map<String, String> data = {
      'Customer Name:': details?.wlinkUserName ?? "",
      'Subscribed Package:': details?.subscribedPackageName ?? "",
      'Subscription Type:': details?.subscribedPackageType ?? "",
      'Full Name:': details?.customerName ?? ""
    };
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
        Text(details?.reserveInfo ?? "",style: regularTextStyle(Palette.textColor, true),),
        const SizedBox(height: halfPadding,),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: data.length,
          itemBuilder: (BuildContext context, int index) {
            String key = data.keys.elementAt(index);
            return TrafficPaymentItemViews(
                title: key, detail: "${data[key]}");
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
      padding: EdgeInsets.all(halfPadding),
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
            return  GeneralInternetPackgesView(
                internetGeneralPackages: widget.internetPojo.internetGeneralPackagesDetails?.packages ?? [],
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
  void packagesResult(InternetGeneralPackages packages) {
    setState(() {
      selectedInternetGeneralPackages = packages;
      selectedPackage = packages.label ?? "";
      isAmount = true;
    });
  }
  Widget amountView() {
    double amt = double.parse(selectedInternetGeneralPackages?.amount ?? "0");
    if (widget.internetPojo.service?.uniqueIdentifier == CategoryServiceConstants.worldlink_online_topup.name){
      amount = amt/100;
    }else{
      amount = amt;
    }
    return Card(
      // color: context.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Amount"),
            Row(
              children: [
                const Text("Total Paying Amount:"),
                const SizedBox(width: extraHalfPadding,),
                Text("${context.localizations.npr} $amount",
                  style: semiMediumTextStyle(Palette.textColor, false),),
              ],
            ),
          ],
        ),
      ),
    );
  }
  bool validateData() {
    if (selectedInternetGeneralPackages == null) {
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
    final addNewHashMap = Map<String, String>.from(widget.internetPojo.internetGeneralPackagesDetails?.hashMapedResponse ?? {});
    addNewHashMap["id"] = selectedInternetGeneralPackages?.id ?? "";
    InternetPojo paymentPojo = InternetPojo(
      hashResponse: addNewHashMap,
    );
    if (widget.internetPojo.serviceCategoryId == "tv"){
      context.read<InternetBloc>().add(RequestTVPaymentEvent(
        serviceIdentifier: widget.internetPojo.service?.uniqueIdentifier ?? "",
        username: widget.internetPojo.userName ?? "",
        customerId: widget.internetPojo.customerId ?? "",
        amount: amount.toString(),
        accountNumber: selectedAccount.accountNumber ?? "",
        mPin: mPin,
        internetGenericPojo: paymentPojo,
      ));
    }else {
      context.read<InternetBloc>().add(RequestInternetPaymentEvent(
        serviceIdentifier: widget.internetPojo.service?.uniqueIdentifier ?? "",
        username: widget.internetPojo.userName ?? "",
        customerId: widget.internetPojo.customerId ?? "",
        amount: amount.toString(),
        accountNumber: selectedAccount.accountNumber ?? "",
        mPin: mPin,
        internetGenericPojo: paymentPojo,
      ));
    }
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.internetPojo.service?.service ?? "",
        context.localizations.transactionId: transId,
        'Service To': widget.internetPojo.userName ?? "",
        context.localizations.amount: "${context.localizations.npr} $amount",
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
