import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/TrafficPaymentItemViews.dart';
import 'package:mbank_app_flutter/ui/services/Internet/CgInternet/CgInternetPackagesView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGeneralView/GeneralInternetPackgesView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetBloc.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesDetailPlanList.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackages.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetPojo.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class CgInternetPaymentView extends StatelessWidget {
  final InternetPojo internetPojo;
  const CgInternetPaymentView({super.key, required this.internetPojo});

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
            child:  CgInternetPaymentViews(internetPojo: internetPojo,),
          ),
        ),
      ),
    );
  }
}
class CgInternetPaymentViews extends StatefulWidget {
  final InternetPojo internetPojo;
  const CgInternetPaymentViews({super.key, required this.internetPojo});

  @override
  State<CgInternetPaymentViews> createState() => _CgInternetPaymentViewsState();
}

class _CgInternetPaymentViewsState extends State<CgInternetPaymentViews> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  CgInternetPackagesDetailPlanList? selectedCgInternetPackagesDetailPlanList;
  String selectedPackage = "";
  bool isAmount = false;
  double? amount;
  late String? requestedId;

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
    final details = widget.internetPojo.cgInternetResponseDetails;
    Map<String, String> data = {
      'State:': details?.state ?? "",
      'Telephone:': details?.telephone ?? "",
      'Name:': details?.name ?? "",
      'Area:': details?.area ?? "",
      'City:': details?.city ?? "",
      'Expire Date:': details?.expiryDate ?? "",
      'Current Plan Name:': details?.currentPlanName ?? "",
      'Status:': details?.status ?? "",
      'Address:': details?.address ?? "",
      'Mobile Number:': details?.mobileNo ?? "",
      'Type:': details?.type ?? "",
      'Nation:': details?.nation ?? "",
      'Email:': details?.email ?? "",
      'Outstanding Amount:': details?.dueAmount ?? "",
      'User Id:': details?.userId ?? "",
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
            return  CgInternetPackagesView(
                didClickedOnPackages: packagesResult, userId: widget.internetPojo.userName ?? "",
            );
          }));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Packages", style: smallTextStyle(Palette.textColor)),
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
  void packagesResult(CgInternetPackagesDetailPlanList packages, requestId) {
    setState(() {
      selectedCgInternetPackagesDetailPlanList = packages;
      selectedPackage = packages.planName ?? "";
      isAmount = true;
      requestedId = requestId;
    });
  }
  Widget amountView() {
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
                Text("${context.localizations.npr} ${selectedCgInternetPackagesDetailPlanList?.amount ?? ""}",
                  style: semiMediumTextStyle(Palette.textColor, false),),
              ],
            ),
          ],
        ),
      ),
    );
  }
  bool validateData() {
    if (selectedCgInternetPackagesDetailPlanList == null) {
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
    final addNewHashMap = Map<String, String>.from(widget.internetPojo.hashResponse ?? {});
    addNewHashMap["hashValue"] = selectedCgInternetPackagesDetailPlanList?.hashValue ?? "";
    addNewHashMap["planName"] = selectedCgInternetPackagesDetailPlanList?.planName ?? "";
    addNewHashMap["amount"] = selectedCgInternetPackagesDetailPlanList?.amount ?? "";
    addNewHashMap["userId"] = widget.internetPojo.userName ?? "";
    addNewHashMap["requestId"] = requestedId ?? "";
    addNewHashMap["mpin"] = mPin;
    InternetPojo paymentPojo = InternetPojo(
      hashResponse: addNewHashMap,
    );
    context.read<InternetBloc>().add(RequestCGInternetPaymentEvent(
      accountNumber: selectedAccount.accountNumber ?? "",
      internetGenericPojo: paymentPojo,
    ));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.details_message ?? "";
      String transId = responseData.details_TransactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.internetPojo.service?.service ?? "",
        context.localizations.transactionId: transId,
        'Service To': widget.internetPojo.userName ?? "",
        context.localizations.amount: "${context.localizations.npr} ${selectedCgInternetPackagesDetailPlanList?.amount ?? ""}",
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}
