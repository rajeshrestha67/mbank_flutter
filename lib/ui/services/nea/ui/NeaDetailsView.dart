import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/Model/ServiceChargeResponse.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/Repository/ServiceChargeRepository.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/SerciceChargeState.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/ServiceChargeBloc.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/ServiceChargeEvent.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_bloc.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_event.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_state.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/repository/NeaRepository.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillDetailResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaCountersResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/pojo/NeaBillPaymentPojo.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/widget/NeaBillDetailsItemView.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/widget/NeaDetailsItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

import '../../../../configs/Dimens.dart';

class NeaDetailsView extends StatefulWidget {
  final NeaBillDetailResponse neaBillDetails;
  final Services neaService;
  String customerId, scNumber;

  final NeaCountersDetails neaCounter;

  NeaDetailsView({
    Key? key,
    required this.neaBillDetails,
    required this.neaService,
    required this.customerId,
    required this.neaCounter,
    required this.scNumber,
  }) : super(key: key);

  @override
  State<NeaDetailsView> createState() => _NeaDetailsViewState();
}

class _NeaDetailsViewState extends State<NeaDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<NeaRepository>(create: (context) => NeaRepository()),
              RepositoryProvider<ServiceChargeRepository>(create: (context) => ServiceChargeRepository()),
            ],
            child: MultiBlocProvider(
                providers: [
                  BlocProvider<NeaBloc>(create: (context) => NeaBloc(repository: context.read<NeaRepository>())),
                  BlocProvider<ServiceChargeBloc>(
                      create: (context) => ServiceChargeBloc(serviceChargeRepository: context.read<ServiceChargeRepository>())),
                ],
                child: NeaDetailsViews(
                  neaBillDetails: widget.neaBillDetails,
                  neaService: widget.neaService,
                  customerId: widget.customerId,
                  neaCounter: widget.neaCounter,
                  scNumber: widget.scNumber,
                ))),
      ),
    );
  }
}

class NeaDetailsViews extends StatefulWidget {
  final NeaBillDetailResponse neaBillDetails;
  final Services neaService;
  final NeaCountersDetails neaCounter;

  String customerId, scNumber;

  NeaDetailsViews({
    Key? key,
    required this.neaBillDetails,
    required this.neaService,
    required this.customerId,
    required this.neaCounter,
    required this.scNumber,
  }) : super(key: key);

  @override
  State<NeaDetailsViews> createState() => _NeaDetailsViewsState();
}

class _NeaDetailsViewsState extends State<NeaDetailsViews> {
  late AppLocalizations localizations;
  late AccountDetail selectedAccount;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<NeaBloc, GlobalApiResponseState>(
              listener: (context, state) {
                switch (state.status) {
                  case GlobalApiStatus.loading:
                    LoadingDialog.show(context, key: UniqueKey());
                    break;
                  case GlobalApiStatus.completed:
                    LoadingDialog.hide(context);
                    if (state is NeaBillPaymentSuccessState) {
                      Toastutils.showToast("Bill paid");
                    }
                    break;
                  case GlobalApiStatus.error:
                    LoadingDialog.hide(context);
                    if (state.exception != null) {
                      ErrorHandler.handleError(state.exception!); // Handle error properly
                    }
                    break;
                  default:
                    LoadingDialog.hide(context);
                }
              },
            ),
            BlocListener<ServiceChargeBloc, GlobalApiResponseState>(listener: (context, state) {
              switch (state.status) {
                case GlobalApiStatus.completed:
                  if (state is ServiceChargeApiSuccessState<ServiceChargeResponse>) {
                    final responseData = state.data;
                    if (responseData != null) {
                      showConfirmView(responseData);
                    }
                  }
                  break;
                case GlobalApiStatus.error:
                  if (state.exception != null) {
                    ErrorHandler.handleError(state.exception!); // Handle error properly
                  }
                  break;
                default:
              }
            }),
          ],
          child: detailView(),
        ),
      ),
    );
  }

  Widget detailView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Electricity"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: SingleChildScrollView(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
                      selectedAccount = accountDetails;
                    }),
                    const SizedBox(height: margin),
                    Padding(
                      padding: const EdgeInsets.only(left: halfMargin),
                      child: Text("Customer Details", style: regularTextStyle(Palette.textColorBlack, true)),
                    ),
                    const SizedBox(height: halfMargin),
                    const DottedDivider(color: Palette.dividerColor),
                    const SizedBox(height: halfMargin),
                    showDetail(),
                    const SizedBox(height: margin),
                    Padding(
                      padding: const EdgeInsets.only(left: halfMargin),
                      child: Text("Bill Details", style: regularTextStyle(Palette.textColorBlack, true)),
                    ),
                    const SizedBox(height: halfMargin),
                    showBillDetails(),
                    const SizedBox(height: margin),
                    proceedBtn(),

                    /*RecentTransactionView(
                        recentTransactionPojo: RecentTransactionPojo(
                            serviceOf: "",
                            hasAssociatedId: false,
                            hasCategoryId: false,
                            associatedId: 0,
                            categoryId: 0),
                      )*/
                  ],
                )),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          try {
            context.read<ServiceChargeBloc>().add(ServiceChargeEventRequest(
                  amount: double.parse(widget.neaBillDetails.details?.hashResponse?["Amount"] ?? "0.0").toString(),
                  id: widget.neaService.id.toString(),
                  serviceType: "SERVICE",
                ));
          } on Exception {
            AppLog.e("Error", "Error: ");
          }
        });
  }

  Widget showDetail() {
    Map<String, String> data = {
      "Name": widget.neaBillDetails.details?.hashResponse?["Customer Name"] ?? "",
      "Customer Id": widget.customerId,
      "Counter": widget.neaCounter.officeCode ?? "",
      "Sc No.": widget.scNumber,
    };

    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (BuildContext context, int index) {
            String key = data.keys.elementAt(index);
            return NeaDetailsItemView(title: key, detail: "${data[key]}");
          }),
    );
  }

  Widget showBillDetails() {
    List<NeaPaymentDetails> neaPaymentDetailList = widget.neaBillDetails.details?.payment ?? [];
    return Card(
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(halfMargin),
        child: Column(
          children: [
            header(),
            const DottedDivider(color: Palette.dividerColor),
            const SizedBox(height: halfMargin),
            ListView.builder(
                shrinkWrap: true,
                itemCount: neaPaymentDetailList.length,
                itemBuilder: (BuildContext context, int index) {
                  return NeaBillDetailsItemView(neaPaymentDetails: neaPaymentDetailList[index]);
                }),
          ],
        ),
      ),
    );
  }

  Widget header() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              "Due date",
              textAlign: TextAlign.start,
              style: regularTextStyle(Palette.textColorBlack, true),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "Bill Amt",
              textAlign: TextAlign.center,
              style: regularTextStyle(Palette.textColorBlack, true),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "Status",
              textAlign: TextAlign.center,
              style: regularTextStyle(Palette.textColorBlack, true),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "Payable Amt",
              textAlign: TextAlign.center,
              style: regularTextStyle(Palette.textColorBlack, true),
            ),
          ),
        ],
      ),
    );
  }

  void showConfirmView(ServiceChargeResponse responseData) {
    Map<String, String> data = {
      "From Account": selectedAccount.accountNumber ?? "",
      "Sc Number": widget.scNumber,
      "Customer Id": widget.customerId,
      "Customer Name": widget.neaBillDetails.details?.hashResponse?["Customer Name"] ?? "",
      "Counter Branch": widget.neaCounter.office ?? "",
      "Payable Amount": "${localizations.currency} ${getNeaBillAmount()}",
      "Charge": "${localizations.currency} ${responseData.details.toString()}",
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

  String getNeaBillAmount() {
    double amount = double.parse(widget.neaBillDetails.details?.hashResponse?["Amount"] ?? "0.0");
    amount = amount / 100;
    return amount.toString();
  }

  void proceedToAuthorization(bool confirmed) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
    );
  }

  void mPinAuthenticated(String mPin) {
    NeaBillPaymentPojo neaBillPaymentPojo = NeaBillPaymentPojo(
      serviceIdentifier: widget.neaService.uniqueIdentifier ?? "",
      scno: widget.scNumber,
      officeCode: widget.neaCounter.officeCode ?? "",
      customerId: widget.customerId,
      customerName: widget.neaBillDetails.details?.hashResponse?["Customer Name"] ?? "",
      amount: double.parse(widget.neaBillDetails.details?.hashResponse?["Amount"] ?? "0.0").toString(),
      hashResponse: widget.neaBillDetails.details?.hashResponse ?? {},
      accountNumber: selectedAccount.accountNumber ?? "",
      mPin: mPin,
    );
    context.read<NeaBloc>().add(NeaBillPaymentEvent(neaBillPaymentPojo: neaBillPaymentPojo));
  }
}
