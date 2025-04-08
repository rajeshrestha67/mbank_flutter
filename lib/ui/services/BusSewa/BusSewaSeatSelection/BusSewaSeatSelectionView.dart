import 'dart:ffi';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaPayementView/BusSewaPaymentView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaSeatSelection/BusSewaSeatSelectionItemView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaBloc.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaEvent.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaState.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/Repository/BusSewaRespository.dart';

class BusSewaSeatSelectionView extends StatefulWidget {
  final BusSewaRequestPojo? busSewaRequestpjo;
  const BusSewaSeatSelectionView({super.key, this.busSewaRequestpjo});

  @override
  State<BusSewaSeatSelectionView> createState() => _BusSewaSeatSelectionViewState();
}

class _BusSewaSeatSelectionViewState extends State<BusSewaSeatSelectionView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
      child: MultiRepositoryProvider(
        providers: [RepositoryProvider<BusSewaRepository>(create: (context) => BusSewaRepository())],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<BusSewaBloc>(
              create: (context) => BusSewaBloc(
                busSewaRepository: context.read<BusSewaRepository>(),
              ),
            )
          ],
          child: BusSewaSeatSelectionViews(busSewaRequestpjo: widget.busSewaRequestpjo,),
        ),
      ),
    ));
  }
}

class BusSewaSeatSelectionViews extends StatefulWidget {
  final BusSewaRequestPojo? busSewaRequestpjo;
  const BusSewaSeatSelectionViews({super.key, this.busSewaRequestpjo});

  @override
  State<BusSewaSeatSelectionViews> createState() => _BusSewaSeatSelectionViewsState();
}

class _BusSewaSeatSelectionViewsState extends State<BusSewaSeatSelectionViews> {
  late AppLocalizations localizations;
  final List<String> selectedSeatsList = [];
  double totalTicketPrice = 0.0;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<BusSewaBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is BusSewaSeatBookingApiSuccessState<BusSewaSeatBookingResponse>) {
              final responseData = state.data?.details;
              if (responseData != null) {
                widget.busSewaRequestpjo?.selectedSeatsList = selectedSeatsList;
                widget.busSewaRequestpjo?.amount = totalTicketPrice.toString();
                navigateToPage(context, BusSewaPaymentView(
                  bookingSeatDetails: responseData,
                    busSewaRequestpjo: widget.busSewaRequestpjo,
                ));
              }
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
      child: formView(),
    );
  }
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Select Seats"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
            child: Padding(
              padding: const EdgeInsets.all(extraSmallPadding),
              child: Column(
                children: [
                  const SizedBox(height: halfMargin),
                  BusInfoView(),
                  SizedBox(height: halfMargin),
                  SeatInfoView(),
                  SizedBox(height: halfMargin),
                  Expanded(child: SeatSelectionView()),
                  SizedBox(height: halfMargin,),
                  TotalPayInfoView()
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget BusInfoView() {
    int availableSeat = 0;
    for (var seat in widget.busSewaRequestpjo?.busSewaTripDetails?.seatLayout ?? []) {
      if (seat.displayName != "na" && seat.bookingStatus == "No") {
        availableSeat += 1;
      }
    }

    return Card(
      color: Palette.white,
      child: Padding(
        padding: EdgeInsets.all(halfPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: EdgeInsets.all(extraSmallPadding),
                child: CachedNetworkImage(
                  imageUrl: "${AppConstants.baseUrl}${AppConstants.serviceImage}${widget.busSewaRequestpjo?.services.icon}",
                  height: 24,
                  width: 24,
                  color: Palette.primaryColor,
                  placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
                  errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
                ),
              ),
            ),
            SizedBox(width: smallMargin),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.busSewaRequestpjo?.busSewaTripDetails?.operator ?? "",
                    maxLines: 2,
                    style: regularTextStyle(Palette.black,false),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.all(extraSmallPadding), // Optional padding
                    child: Text(widget.busSewaRequestpjo?.busSewaTripDetails?.busType ?? "",
                      style: extraSmallTextStyle(Palette.black),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(width: smallMargin),
            Column(
              children: [
                Text("Available Seats",
                  maxLines: 2,
                  style: regularTextStyle(Palette.black,false),
                ),
                Text(availableSeat.toString() ?? "",
                  style: regularTextStyle(Palette.black,false),
                ),
              ]
            ),
          ],
        ),
      ),
    );
  }
  Widget SeatInfoView() {
    return Card(
      color: Palette.white,
      child: Padding(
        padding: EdgeInsets.only(left: padding,top: smallPadding,right: padding,bottom: smallPadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Image.asset(
                  "assets/icons/ic_seat.png",
                  height: 30,
                  width: 30,
                  color: Palette.black,
                ),
                Text("Available",style: smallTextStyle(Palette.black,))
              ],
            ),
            Column(
              children: [
                Image.asset(
                  "assets/icons/ic_seat.png",
                  height: 30,
                  width: 30,
                  color: Palette.green,
                ),
                Text("Selected",style: smallTextStyle(Palette.black,))
              ],
            ),
            Column(
              children: [
                Image.asset(
                  "assets/icons/ic_SelectSeat.png",
                  height: 30,
                  width: 30,
                  color: Palette.grey,
                ),
                Text("Booked",style: smallTextStyle(Palette.black,))
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget SeatSelectionView() {
    final seatLayout = widget.busSewaRequestpjo?.busSewaTripDetails?.seatLayout ?? [];
    final int noOfColumn =  widget.busSewaRequestpjo?.busSewaTripDetails?.noOfColumn ?? 0;

    return Card(
      color: Palette.white,
      child: Padding(
        padding: EdgeInsets.all(halfMargin),
        child: GridView.builder(
          shrinkWrap: true,
          // physics: const NeverScrollableScrollPhysics(), // Prevents inner scrolling
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: noOfColumn,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
          ),
          itemCount: seatLayout.length,
          itemBuilder: (BuildContext context, int index) {
            return BusSewaSeatSelectionItemView(
              seatDetails: seatLayout[index],
              selectedSeatsList: selectedSeatsList,
              onSeatTap: (seatName ) {
                setState(() {
                  if (seatLayout[index].bookingStatus != "Yes") {
                    if (seatLayout[index].isBusSeatSelected == false) {
                      if (selectedSeatsList.length < 6) {
                        seatLayout[index].isBusSeatSelected = true;
                        selectedSeatsList.add(seatName);
                      } else {
                        Toastutils.showToast("Maximum selection is 6 seats only.");
                      }
                    } else {
                      if (selectedSeatsList.contains(seatName)) {
                        selectedSeatsList.remove(seatName);
                      }
                      seatLayout[index].isBusSeatSelected = false;
                    }
                  }
                });
              },
            );
          },
        ),
      ),
    );
  }
  Widget TotalPayInfoView() {
    totalTicketPrice = selectedSeatsList.length * (widget.busSewaRequestpjo?.busSewaTripDetails?.ticketPrice ?? 0);
    return Card(
      color: Palette.white,
      child: Padding(
        padding: EdgeInsets.all(halfMargin),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Selected Seats",style: regularTextStyle(Palette.black,false)),
                  Text(selectedSeatsList.join(","),style: smallTextStyle(Palette.black),maxLines: 2,),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Total Price",style: regularTextStyle(Palette.black,false)),
                Text("NPR. ${totalTicketPrice}",style: smallTextStyle(Palette.black)),
              ],
            ),
            proceedBtn()
          ],
        ),
      ),
    );
  }
  Widget proceedBtn() {
    return Padding(
      padding: EdgeInsets.only(left: 10),
      child: AppButton(
        height: 40,
        minWidth: 30,
        text: localizations.bookNow,
        onPressed: () {
          if (selectedSeatsList.length > 0){
            context.read<BusSewaBloc>().add(BusSewaSeatBookingRequest(
                amount: widget.busSewaRequestpjo?.busSewaTripDetails?.ticketPrice.toString() ?? "0",
                seats: selectedSeatsList,
                busId: widget.busSewaRequestpjo?.busSewaTripDetails?.id.toString() ?? "0"
            ));
          }else{
            Toastutils.showToast("Please select seats");
          }
        },
      ),
    );
  }
}
