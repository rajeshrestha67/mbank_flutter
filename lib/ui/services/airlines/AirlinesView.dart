import 'package:animated_toggle/animated_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesDepartureFlightListView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesLocationListView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_bloc.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightAvailabilityRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/repository/AirlinesRepository.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/PassengerSelectorView.dart';


class AirlinesView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const AirlinesView({super.key, required this.categoryDetails});

  @override
  State<AirlinesView> createState() => _AirlinesViewState();
}

class _AirlinesViewState extends State<AirlinesView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: MultiRepositoryProvider(
              providers: [RepositoryProvider<AirlinesRepository>(create: (context) => AirlinesRepository())],
              child: MultiBlocProvider(providers: [
                /*BlocProvider<AirlinesBloc>(
                  create: (context) => AirlinesBloc(
                    repository: context.read<AirlinesRepository>(),
                  )..add(FetchAirlinesNationalityEvent()),
                ),*/
                BlocProvider<AirlinesBloc>(
                  create: (context) {
                    final bloc = AirlinesBloc(
                      repository: context.read<AirlinesRepository>(),
                    );
                    bloc.add(FetchAirlinesNationalityEvent());
                    bloc.add(FetchAirlinesLocationEvent());
                    return bloc;
                  },
                )
              ], child: AirlinesPage(categoryDetails: widget.categoryDetails)))),
    );
  }
}

class AirlinesPage extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const AirlinesPage({super.key, required this.categoryDetails});

  @override
  State<AirlinesPage> createState() => _AirlinesPageState();
}

class _AirlinesPageState extends State<AirlinesPage> with TickerProviderStateMixin {
  int adultPassengers = 0;
  int childPassengers = 0;

  List<AirlinesLocationDetails> airlinesLocationDetailsList = List.empty();
  AirlinesLocationDetails? fromLocation;
  AirlinesLocationDetails? toLocation;

  List<AirlinesNationalityDetails> nationalityList = List.empty();
  late AirlinesNationalityDetails selectedNationality;

  DateTime? departureDate;
  DateTime? arrivalDate;

  int selectedIndex = 0;
  int tripSelectedIndex = 0;

  bool isRoundTrip = false;

  late Services airlinesService;

  @override
  void initState() {
    super.initState();
    if (widget.categoryDetails.services != null) {
      airlinesService = widget.categoryDetails.services![0];
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AirlinesBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            //Airlines Nationality fetch
            if (state is AirlinesNationalityApiSuccessState) {
              LoadingDialog.hide(context);
              setState(() {
                AirlinesNationalityResponse airlinesNationalityResponse = state.data;
                nationalityList = airlinesNationalityResponse.detail ?? List.empty();
                if (nationalityList.isNotEmpty) {
                  selectedNationality = nationalityList[0];
                }
              });
            }
            //airlines locations
            if (state is AirlinesLocationApiSuccessState) {
              AirlinesLocationsResponse airlinesLocationsResponse = state.data;
              airlinesLocationDetailsList = airlinesLocationsResponse.detail ?? List.empty();
            }

            /**
             * flight availability response
             */
            if (state is FlightAvailabilityApiSuccessState) {
              LoadingDialog.hide(context);
              AirlinesFlightAvailabilityResponse response = state.data;
              navigateToFlightListView(response.detail);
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
        CurvedToolBar(titleName: "Airlines"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    tripSelector(),
                    inputForm(),
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget tripSelector() {
    return Center(
      child: AnimatedHorizontalToggle(
        taps: const ['One Way', 'Round Trip'],
        width: MediaQuery.of(context).size.width - 40,
        height: 48,
        duration: const Duration(milliseconds: 1),
        initialIndex: 0,
        background: Colors.black.withOpacity(0.1),
        activeColor: Palette.primaryColor,
        activeTextStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
        inActiveTextStyle: regularTextStyle(Palette.textColor, false),
        horizontalPadding: 4,
        verticalPadding: 4,
        activeHorizontalPadding: 2,
        activeVerticalPadding: 4,
        radius: 10,
        onChange: (int currentIndex, int targetIndex) {
          if (tripSelectedIndex != targetIndex) {
            tripSelectedIndex = targetIndex;
            setState(() {
              isRoundTrip = targetIndex == 1;
            });
          }
        },
        showActiveButtonColor: true,
        // her you can add the local to control the alignment like if you use en its the normal to start from left to right
        // and if you use ar the will start from right to left
        local: 'en',
      ),
    );
  }

  Widget inputForm() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          locationSelector(),
          const SizedBox(height: margin),
          dateSelector(),
          const SizedBox(height: margin),
          passengerSelector(),
          const SizedBox(height: margin),
          Text("Nationality", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfPadding),
          nationalityView(),
          proceedBtn()
        ],
      ),
    );
  }

  Widget locationSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        fromSelector(),
        Image.asset(
          "assets/icons/ic_flight.png",
          height: 40,
          width: 40,
          color: Palette.orange,
        ),
        toSelector(),
      ],
    );
  }

  Widget dateSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        departureDateSelector(),
        arrivalDateSelector(),
      ],
    );
  }

  Widget departureDateSelector() {
    return GestureDetector(
      onTap: () async {
        DateTime currentDate = DateTime.now();
        DateTime? pickedDate = await context.selectDate(firstDate: currentDate);

        setState(() {
          departureDate = pickedDate;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Departure", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfMargin),
          Row(
            children: [
              Image.asset(
                "assets/icons/ic_calendar.png",
                height: 15,
                width: 15,
                color: Palette.textColorBlack,
              ),
              const SizedBox(width: halfMargin),
              (departureDate == null)
                  ? Text("Select date", style: mediumTextStyle(Palette.textColor, true))
                  : Text(DateTimeUtility.getFormatedDate(departureDate!, DateTimeUtility.FORMAT_1), style: mediumTextStyle(Palette.textColor, true)),
            ],
          )
        ],
      ),
    );
  }

  Widget arrivalDateSelector() {
    DateTime currentDate = DateTime.now();
    return Visibility(
      visible: isRoundTrip,
      child: GestureDetector(
        onTap: () async {
          DateTime? pickedDate = await context.selectDate(firstDate: currentDate);
          setState(() {
            arrivalDate = pickedDate;
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("Arrival", style: smallTextStyle(Palette.textColor)),
            const SizedBox(height: halfMargin),
            Row(
              children: [
                Image.asset(
                  "assets/icons/ic_calendar.png",
                  height: 15,
                  width: 15,
                  color: Palette.textColorBlack,
                ),
                const SizedBox(width: halfMargin),
                (arrivalDate == null)
                    ? Text("Select date", style: mediumTextStyle(Palette.textColor, true))
                    : Text(DateTimeUtility.getFormatedDate(arrivalDate!, DateTimeUtility.FORMAT_1), style: mediumTextStyle(Palette.textColor, true)),
              ],
            )
          ],
        ),
      ),
    );
  }

  void locationDetailResult(AirlinesLocationDetails locationDetails, String type) {
    setState(() {
      if (type == "from") {
        fromLocation = locationDetails;
      } else {
        toLocation = locationDetails;
      }
    });
  }

  Widget fromSelector() {
    return GestureDetector(
      onTap: () {
        navigateToPage(
            context,
            AirlinesLocationListView(
              type: "from",
              airlinesLocationDetailsList: airlinesLocationDetailsList,
              locationDetailResult: locationDetailResult,
            ));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("From", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfPadding),
          (fromLocation == null)
              ? Text("Select City", style: semiMediumTextStyle(Palette.textColor, true))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fromLocation?.sectorName ?? "", style: mediumTextStyle(Palette.green, true)),
                    Text("(${fromLocation?.sectorCode})", style: smallTextStyle(Palette.green))
                  ],
                ),
        ],
      ),
    );
  }

  Widget toSelector() {
    return GestureDetector(
      onTap: () {
        navigateToPage(
            context,
            AirlinesLocationListView(
              type: "to",
              airlinesLocationDetailsList: airlinesLocationDetailsList,
              locationDetailResult: locationDetailResult,
            ));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text("To", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfPadding),
          (toLocation == null)
              ? Text("Select City", style: semiMediumTextStyle(Palette.textColor, true))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(toLocation?.sectorName ?? "", style: mediumTextStyle(Palette.green, true)),
                    Text("(${toLocation?.sectorCode})", style: smallTextStyle(Palette.green))
                  ],
                ),
        ],
      ),
    );
  }

  Widget passengerSelector() {
    return GestureDetector(
      onTap: () {
        showPassengerSelectorView();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Passenger", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfMargin),
          Row(
            children: [
              Image.asset(
                "assets/icons/ic_passenger.png",
                height: 15,
                width: 15,
                color: Palette.textColorBlack,
              ),
              const SizedBox(width: halfMargin),
              Text((adultPassengers == 0 && childPassengers == 0) ? "Select Passengers" : "${getAdultPassengers()} ${getChildrenPassengers()}",
                  style: semiMediumTextStyle(Palette.textColor, true)),
            ],
          )
        ],
      ),
    );
  }

  String getAdultPassengers() {
    if (adultPassengers > 0) {
      return "$adultPassengers Adult, ";
    } else {
      return "";
    }
  }

  String getChildrenPassengers() {
    if (childPassengers > 0) {
      return "$childPassengers Children";
    } else {
      return "";
    }
  }

  void showPassengerSelectorView() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
      ),
      builder: (context) {
        return PassengerSelectorView(
          adultPassenger: adultPassengers,
          childPassenger: childPassengers,
          onPassengerCountChanged: (adultPassengers, childPassengers) {
            setState(() {
              this.adultPassengers = adultPassengers;
              this.childPassengers = childPassengers;
            });
          },
        );
      },
    );
  }

  Widget nationalityView() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        itemCount: nationalityList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          bool isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () {
              selectedNationality = nationalityList[index];
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
                color: isSelected ? Palette.green : Palette.ltGrey,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Text(
                  nationalityList[index].nationalityName ?? "",
                  style: regularTextStyle((isSelected ? Palette.white : Palette.textColor), false),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget proceedBtn() {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: AppButton(
          text: context.localizations.proceed,
          onPressed: () {
            if (validateInputFields()) {
              FlightAvailabilityRequestPojo pojo = FlightAvailabilityRequestPojo(
                airlinesService.uniqueIdentifier ?? "",
                DateTimeUtility.getFormatedDate(departureDate!, DateTimeUtility.FORMAT_0),
                (isRoundTrip) ? DateTimeUtility.getFormatedDate(arrivalDate!, DateTimeUtility.FORMAT_0) : "",
                (fromLocation != null) ? fromLocation!.sectorCode ?? "" : "",
                (toLocation != null) ? toLocation!.sectorCode ?? "" : "",
                (isRoundTrip) ? "R" : "O",
                adultPassengers.toString(),
                childPassengers.toString(),
                selectedNationality.nationalityCode ?? "",
              );
              context.read<AirlinesBloc>().add(FetchFlightAvailabilityEvent(flightAvailabilityRequestPojo: pojo));
            }
          }),
    );
  }

  bool validateInputFields() {
    if (fromLocation == null) {
      Toastutils.showToast("Please select from location");
      return false;
    }

    if (toLocation == null) {
      Toastutils.showToast("Please select to location");
      return false;
    }

    if (departureDate == null) {
      Toastutils.showToast("Please select departure date");
      return false;
    }

    if (isRoundTrip) {
      if (arrivalDate == null) {
        Toastutils.showToast("Please select arrival date");
        return false;
      }
    }

    if (adultPassengers == 0 && childPassengers == 0) {
      Toastutils.showToast("Please select passengers");
      return false;
    }
    return true;
  }

  void setDefaultLocations() {}

  void navigateToFlightListView(Detail? detail) {
    if (detail != null) {
      FlightRequestPojo flightRequestPojo = FlightRequestPojo(
        services: airlinesService,
        isRoundTrip: isRoundTrip,
        departureDate: DateTimeUtility.getFormatedDate(departureDate!, DateTimeUtility.FORMAT_1),
        adultCount: adultPassengers,
        childCount: childPassengers,
        nationalityDetails: selectedNationality,
        nationalityList: nationalityList
      );
      if (arrivalDate != null) {
        flightRequestPojo.arrivalDate = DateTimeUtility.getFormatedDate(arrivalDate!, DateTimeUtility.FORMAT_1);
      }
      navigateToPage(
          context,
          AirlinesDepartureFlightListView(
            availableFlights: detail,
            flightRequestPojo: flightRequestPojo,
          ));
    }
  }
}
