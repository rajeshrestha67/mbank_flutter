import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaBloc.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/Repository/BusSewaRespository.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class BusSewaPaymentView extends StatefulWidget {
  final BusSewaSeatBookingDetails bookingSeatDetails;
  final Services services;
  final BusSewaTripDetails selectedBusDetails;
  final List<String> selectedSeatsList;
  const BusSewaPaymentView({super.key, required this.bookingSeatDetails, required this.services, required this
      .selectedBusDetails, required this.selectedSeatsList});

  @override
  State<BusSewaPaymentView> createState() => _BusSewaPaymentViewState();
}

class _BusSewaPaymentViewState extends State<BusSewaPaymentView> {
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
              child: BusSewaPaymentViews(bookingSeatDetails: widget.bookingSeatDetails, services: widget.services, selectedBusDetails:
              widget.selectedBusDetails, selectedSeatsList: widget.selectedSeatsList,),
            ),
          ),
        ));
  }
}
class BusSewaPaymentViews extends StatefulWidget {
  final BusSewaSeatBookingDetails bookingSeatDetails;
  final Services services;
  final BusSewaTripDetails selectedBusDetails;
  final List<String> selectedSeatsList;
  const BusSewaPaymentViews({super.key, required this.bookingSeatDetails, required this.services, required this
      .selectedBusDetails, required this.selectedSeatsList});

  @override
  State<BusSewaPaymentViews> createState() => _BusSewaPaymentViewsState();
}

class _BusSewaPaymentViewsState extends State<BusSewaPaymentViews> {
  late AppLocalizations localizations;
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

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
        CurvedToolBar(titleName: widget.bookingSeatDetails.ticketSrlNo),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
            child: Padding(
              padding: const EdgeInsets.all(extraSmallPadding),
              child: Column(
                children: [
                  const SizedBox(height: halfMargin),
                  AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
                    selectedAccount = accountDetails;
                    selectedAccountError = false;
                  }),
                  const SizedBox(height: halfMargin),
                  InfoView()
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget InfoView(){
    return Container(
      width: double.infinity,
      child: Card(
        color: Palette.white,
        // width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(halfPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.selectedBusDetails.operator ?? "",
                maxLines: 2,
                style: regularTextStyle(Palette.black,false),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.all(extraSmallPadding), // Optional padding
                    child: Text(
                      widget.selectedBusDetails.busType ?? "",
                      style: extraSmallTextStyle(Palette.black),
                    ),
                  ),
                  Text("Timer",
                    maxLines: 2,
                    style: regularTextStyle(Palette.red,false),
                  ),
                ],
              ),
              SizedBox(height: halfMargin,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Seat(s) Occupied",
                        style: regularTextStyle(Palette.black,false),
                      ),
                      Text(widget.selectedSeatsList.length.toString(),
                        style: smallTextStyle(Palette.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("Seat(s) Number",
                        style: regularTextStyle(Palette.black,false),
                      ),
                      Text(widget.selectedSeatsList.join(","),
                        style: smallTextStyle(Palette.black,),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

