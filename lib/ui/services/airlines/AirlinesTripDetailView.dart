import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesPassengerDetailView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_bloc.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightReservePojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/repository/AirlinesRepository.dart';


class AirlinesTripDetailView extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const AirlinesTripDetailView({
    super.key,
    required this.flightRequestPojo,
  });

  @override
  State<AirlinesTripDetailView> createState() => _AirlinesTripDetailViewState();
}

class _AirlinesTripDetailViewState extends State<AirlinesTripDetailView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [RepositoryProvider<AirlinesRepository>(create: (context) => AirlinesRepository())],
            child: MultiBlocProvider(
                providers: [
                  BlocProvider<AirlinesBloc>(
                      create: (context) => AirlinesBloc(
                            repository: context.read<AirlinesRepository>(),
                          )),
                ],
                child: AirlinesTripDetailPage(
                  flightRequestPojo: widget.flightRequestPojo,
                ))),
      ),
    );
  }
}

class AirlinesTripDetailPage extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const AirlinesTripDetailPage({
    super.key,
    required this.flightRequestPojo,
  });

  @override
  State<AirlinesTripDetailPage> createState() => _AirlinesTripDetailPageState();
}

class _AirlinesTripDetailPageState extends State<AirlinesTripDetailPage> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AirlinesBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            /**
           * reserve flight
           */
            if (state is FlightReserveApiSuccessState) {
              LoadingDialog.hide(context);
              widget.flightRequestPojo.flightReserveResponse = state.data;
              navigateToPage(
                  context,
                  AirlinesPassengerDetailView(
                    flightRequestPojo: widget.flightRequestPojo,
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
      child: detailView(),
    );
  }

  Widget detailView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Trip Details"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.backgroundColor,
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Departure", style: regularTextStyle(Palette.textColor, true)),
                    const SizedBox(height: margin),
                    (widget.flightRequestPojo.departureFlight != null)
                        ? tripDetail(widget.flightRequestPojo.departureFlight!)
                        : const SizedBox.shrink(),
                    (widget.flightRequestPojo.arrivalFlight != null)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const DottedDivider(height: 1, color: Palette.dividerColor),
                              const SizedBox(height: 32),
                              Text("Return", style: regularTextStyle(Palette.textColor, true)),
                              tripDetail(widget.flightRequestPojo.arrivalFlight!),
                            ],
                          )
                        : const SizedBox.shrink(),
                    const SizedBox(height: margin),
                    const DottedDivider(height: 1, color: Palette.dividerColor),
                    const SizedBox(height: margin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total Amount", style: mediumTextStyle(Palette.textColor, false)),
                        Text("${context.localizations.currency} ${getTotalAmount()}", style: mediumTextStyle(Palette.textColor, true)),
                      ],
                    ),
                    proceedBtn(),
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget tripDetail(Availability flight) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: halfPadding),
              airlinesLogo("${AppConstants.baseUrl}${ApiConstants.airlinesImageEndpoint}${flight.airlineImage}"),
              const SizedBox(height: halfPadding),
              Row(
                children: [
                  Text(flight.departure ?? "", style: mediumTextStyle(Palette.textColorBlack, true)),
                  const SizedBox(width: halfPadding),
                  Image.asset("assets/icons/ic_long_arrow_right.png", height: 15, width: 15, color: Palette.black),
                  const SizedBox(width: halfPadding),
                  Text(
                    flight.arrival ?? "",
                    style: mediumTextStyle(Palette.textColorBlack, true),
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              const SizedBox(height: halfPadding),
              Text("${flight.airline} | ${flight.aircraftType}", style: regularTextStyle(Palette.textColor, true)),
              Text("Flight No: ${flight.flightNo} ", style: regularTextStyle(Palette.textColor, true)),
              const SizedBox(height: halfPadding),
              departureAndArrivalTime(flight),
              const SizedBox(height: halfPadding),
              Row(
                children: [
                  Image.asset("assets/icons/ic_clock.png", height: 12, width: 12, color: Palette.iconColor),
                  const SizedBox(width: 4),
                  Text(DateTimeUtility.subtractTime(flight.departureTime ?? "", flight.arrivalTime ?? ""),
                      style: regularTextStyle(Palette.textColor, false)),
                  const SizedBox(width: halfPadding),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Image.asset(
                      "assets/icons/ic_star.png",
                      height: 12,
                      width: 12,
                      color: Palette.iconColor,
                    ),
                  ),
                  Text("Class", style: regularTextStyle(Palette.textColor, false)),
                  const SizedBox(width: halfPadding),
                  Text(flight.flightClassCode ?? ""),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Image.asset(
                    "assets/icons/ic_luggage.png",
                    height: 13,
                    width: 13,
                    color: Palette.iconColor,
                  ),
                  Text("Total Luggage: ${flight.freeBaggage}", style: regularTextStyle(Palette.textColor, false)),
                ],
              ),
              const SizedBox(height: 4),

              //
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("${flight.currency} ${flight.totalFare}", style: semiMediumTextStyle(Palette.textColor, true)),
              const SizedBox(height: halfPadding),
              Text(" ${isRefundable(flight.refundable ?? "F")}", style: smallTextStyle(Palette.textColor)),
              cashbackView(flight)
            ],
          ),
        ],
      ),
    );
  }

  String isRefundable(String refundCode) {
    if (refundCode.toLowerCase() == "f") {
      return "Non-Refundable";
    } else {
      return "Refundable";
    }
  }

  Widget airlinesLogo(String url) {
    return CachedNetworkImage(
      width: 100,
      height: 30,
      imageUrl: url,
      fadeInDuration: const Duration(milliseconds: 300),
      placeholder: (context, url) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
      errorWidget: (context, url, error) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
    );
  }

  Widget departureAndArrivalTime(Availability flight) {
    return Row(
      children: [
        Text(
          flight.departureTime ?? "",
          style: regularTextStyle(Palette.textColor, true),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Image.asset("assets/icons/ic_plane.png", height: 15, width: 15),
        ),
        Text(
          flight.arrivalTime ?? "",
          style: regularTextStyle(Palette.textColor, true),
        ),
      ],
    );
  }

  String getTotalAmount() {
    double totalFare = 0;
    if (widget.flightRequestPojo.arrivalFlight != null) {
      double arrivalFare = widget.flightRequestPojo.arrivalFlight?.totalFare ?? 0.0;
      double departureFare = widget.flightRequestPojo.departureFlight?.totalFare ?? 0.0;
      totalFare = departureFare + arrivalFare;
    } else {
      totalFare = widget.flightRequestPojo.departureFlight?.totalFare ?? 0.0;
    }
    widget.flightRequestPojo.totalAmount = totalFare;
    return totalFare.toString();
  }

  String getTotalCashback() {
    double totalCashback = 0;
    if (widget.flightRequestPojo.arrivalFlight != null) {
      double arrivalCashback = widget.flightRequestPojo.arrivalFlight?.cashBack ?? 0.0;
      double departureCashback = widget.flightRequestPojo.departureFlight?.cashBack ?? 0.0;
      totalCashback = arrivalCashback + departureCashback;
    } else {
      totalCashback = widget.flightRequestPojo.departureFlight?.cashBack ?? 0.0;
    }
    widget.flightRequestPojo.cashback = totalCashback;
    return totalCashback.toString();
  }

  Widget cashbackView(Availability flight) {
    return (flight.cashBack != null)
        ? Row(
            children: [
              Text("Cashback", style: smallTextStyle(Palette.textColor)),
              Text("${flight.currency} ${getCashback(flight.cashBack)}", style: smallTextStyle(Palette.textColor)),
            ],
          )
        : const SizedBox.shrink();
  }

  String getCashback(String cashback) {
    if (cashback.isNotEmpty && cashback != "null") {
      return cashback;
    } else {
      return "0.0";
    }
  }

  Widget proceedBtn() {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: AppButton(
          text: context.localizations.proceed,
          onPressed: () {
            FlightReservePojo flightReservePojo = FlightReservePojo(
              widget.flightRequestPojo.services.uniqueIdentifier!,
              widget.flightRequestPojo.departureFlight?.flightId ?? "",
              (widget.flightRequestPojo.arrivalFlight == null) ? "" : widget.flightRequestPojo.arrivalFlight!.flightId ?? "",
              ((widget.flightRequestPojo.departureFlight?.totalFare ?? 0.0) + (widget.flightRequestPojo.arrivalFlight?.totalFare ?? 0.0)).toString(),
              ((widget.flightRequestPojo.departureFlight?.cashBack ?? 0.0) + (widget.flightRequestPojo.arrivalFlight?.cashBack ?? 0.0)).toString(),
            );
            context.read<AirlinesBloc>().add(FlightReserveEvent(flightReservePojo: flightReservePojo));
          }),
    );
  }
}
