import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_bloc.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/airlines/flightBookView/model/FlightBookResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/flightBookView/widget/PassengerItemView.dart';
import 'package:mbank_app_flutter/ui/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/airlines/model/pojo/PassengerDetailPojo.dart';
import 'package:mbank_app_flutter/ui/airlines/repository/AirlinesRepository.dart';
import 'package:mbank_app_flutter/ui/airlines/widget/AirlinesTripDetailWidget.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class FlightBookView extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const FlightBookView({super.key, required this.flightRequestPojo});

  @override
  State<FlightBookView> createState() => _FlightBookViewState();
}

class _FlightBookViewState extends State<FlightBookView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
          child: MultiRepositoryProvider(
              providers: [RepositoryProvider<AirlinesRepository>(create: (context) => AirlinesRepository())],
              child: MultiBlocProvider(
                providers: [
                  BlocProvider<AirlinesBloc>(create: (context) => AirlinesBloc(repository: context.read<AirlinesRepository>())),
                ],
                child: FlightBookPage(flightRequestPojo: widget.flightRequestPojo),
              ))),
    );
  }
}

class FlightBookPage extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const FlightBookPage({super.key, required this.flightRequestPojo});

  @override
  State<FlightBookPage> createState() => _FlightBookPageState();
}

class _FlightBookPageState extends State<FlightBookPage> {
  late AccountDetail selectedAccount;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AirlinesBloc, GlobalApiResponseState>(
          listener: (context, state) {
            switch (state.status) {
              case GlobalApiStatus.loading:
                LoadingDialog.show(context, key: const ObjectKey(""));
                break;
              case GlobalApiStatus.completed:
                LoadingDialog.hide(context);
                if (state is FlightBookApiSuccessState) {
                  FlightBookResponse responseData = state.data;
                  String message = responseData.message ?? "";
                  String transId = responseData.transactionIdentifier ?? "";
                  Map<String, String> data = {
                    context.localizations.service: "${widget.flightRequestPojo.services.service}",
                    context.localizations.transactionId: transId,
                    "Departure": "",
                    "Airlines": widget.flightRequestPojo.departureFlight?.airline ?? "",
                    "Flight No": widget.flightRequestPojo.departureFlight?.flightNo ?? "",
                    "Departure Date": widget.flightRequestPojo.departureFlight?.flightDate ?? "",
                    "Time":
                        "Departure: ${widget.flightRequestPojo.departureFlight?.departureTime} - Arrival: ${widget.flightRequestPojo.departureFlight?.arrivalTime}",
                  };
                  if (widget.flightRequestPojo.arrivalFlight != null) {
                    Map<String, String> arrivalData = {
                      context.localizations.service: "${widget.flightRequestPojo.services.service}",
                      context.localizations.transactionId: transId,
                      "Arrival": "",
                      "Airlines": widget.flightRequestPojo.arrivalFlight?.airline ?? "",
                      "Flight No": widget.flightRequestPojo.arrivalFlight?.flightNo ?? "",
                      "Departure Date": widget.flightRequestPojo.arrivalFlight?.flightDate ?? "",
                      "Time":
                          "Departure: ${widget.flightRequestPojo.arrivalFlight?.departureTime} - Arrival: ${widget.flightRequestPojo.departureFlight?.arrivalTime}",
                    };

                    data.addAll(arrivalData);
                  }
                  navigateToPage(
                      context,
                      TransactionSuccessView(
                        data: data,
                        transactionId: transId,
                        message: message,
                      ));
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
        ),
      ],
      child: detailView(),
    );
  }

  Widget detailView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Confirmation"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin, left: halfPadding, right: halfPadding),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  accountView(),
                  contactPersonView(),
                  const SizedBox(height: halfPadding),
                  Text("Passenger details", style: regularTextStyle(Palette.textColor, true)),
                  passengerDetailListView(),
                  const SizedBox(height: padding),
                  totalAmountView(),
                  const SizedBox(height: padding),
                  proceedBtn()
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget totalAmountView() {
    return Card(
      color: Palette.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Transaction Amount", style: regularTextStyle(Palette.textColor, true)),
                Text("${context.localizations.currency} ${widget.flightRequestPojo.totalAmount}", style: regularTextStyle(Palette.textColor, true)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Cashback", style: regularTextStyle(Palette.textColor, true)),
                Text("${context.localizations.currency} ${widget.flightRequestPojo.cashback ?? 0.0}",
                    style: regularTextStyle(Palette.textColor, true)),
              ],
            ),
            const DottedDivider(height: 2, color: Palette.dividerColor),
            const SizedBox(height: padding),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Paying Amount", style: regularTextStyle(Palette.textColor, true)),
                Text("${context.localizations.currency} ${widget.flightRequestPojo.totalAmount}", style: regularTextStyle(Palette.textColor, true)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () {
          navigateToPage(context, PaymentAuthenticationView(mPinResult: mPinAuthenticated));
        });
  }

  void mPinAuthenticated(String mPin) {
    context.read<AirlinesBloc>().add(FlightBookEvent(
          flightRequestPojo: widget.flightRequestPojo,
          mPin: mPin,
          accountNumber: selectedAccount.accountNumber ?? "",
        ));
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

  Widget contactPersonView() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Contact details", style: regularTextStyle(Palette.textColor, true)),
          const SizedBox(height: halfPadding),
          Text(
            "Name: ${widget.flightRequestPojo.contactPersonPojo?.name}",
            style: regularTextStyle(Palette.textColorBlack, true),
          ),
          Text(
            "Mobile: ${widget.flightRequestPojo.contactPersonPojo?.mobileNumber}",
            style: smallTextStyle(Palette.textColor),
          ),
          Text(
            "Email: ${widget.flightRequestPojo.contactPersonPojo?.email}",
            style: smallTextStyle(Palette.textColor),
          ),
          const SizedBox(height: padding),
          const DottedDivider(height: 1, color: Palette.dividerColor)
        ],
      ),
    );
  }

  Widget passengerDetailListView() {
    List<PassengerDetailPojo> passengersList = widget.flightRequestPojo.passengersList ?? [];
    return (passengersList.isNotEmpty)
        ? Expanded(
            child: ListView.builder(
              itemCount: passengersList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  child: Padding(
                    padding: const EdgeInsets.only(left: padding),
                    child: PassengerItemView(passengerDetailPojo: passengersList[index]),
                  ),
                );
              },
            ),
          )
        : const SizedBox.shrink();
  }
}
