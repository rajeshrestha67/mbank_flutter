import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/airlines/AirlinesLocationListView.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_bloc.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/repository/AirlinesRepository.dart';
import 'package:mbank_app_flutter/ui/airlines/widget/PassengerSelectorView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

import '../../configs/Dimens.dart';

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
              ], child: const AirlinesPage()))),
    );
  }
}

class AirlinesPage extends StatefulWidget {
  const AirlinesPage({super.key});

  @override
  State<AirlinesPage> createState() => _AirlinesPageState();
}

class _AirlinesPageState extends State<AirlinesPage> with TickerProviderStateMixin {
  final FocusNode oneWayFocusNode = FocusNode();
  final FocusNode roundTripFocusNode = FocusNode();

  int adultPassengers = 0;
  int childPassengers = 0;

  List<AirlinesLocationDetails> airlinesLocationDetailsList = List.empty();
  AirlinesLocationDetails? fromLocation;
  AirlinesLocationDetails? toLocation;

  List<AirlinesNationalityDetails> nationalityList = List.empty();
  late AirlinesNationalityDetails selectedNationality;

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    oneWayFocusNode.requestFocus();
    oneWayFocusNode.addListener(() => setState(() {}));
    roundTripFocusNode.addListener(() => setState(() {}));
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
            LoadingDialog.hide(context);
            /**
             * Airlines Nationality fetch
             */
            if (state is AirlinesNationalityApiSuccessState) {
              setState(() {
                AirlinesNationalityResponse airlinesNationalityResponse = state.data;
                nationalityList = airlinesNationalityResponse.detail ?? List.empty();
              });
            }

            /**
             * airlines locations
             */
            if (state is AirlinesLocationApiSuccessState) {
              AirlinesLocationsResponse airlinesLocationsResponse = state.data;
              airlinesLocationDetailsList = airlinesLocationsResponse.detail ?? List.empty();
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

  @override
  void dispose() {
    oneWayFocusNode.dispose();
    roundTripFocusNode.dispose();
    super.dispose();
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  tripSelector(),
                  inputForm(),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget tripSelector() {
    return Container(
      padding: const EdgeInsets.all(halfPadding),
      child: Container(
        decoration: BoxDecoration(
          color: Palette.ltGrey, // Background color
          borderRadius: BorderRadius.circular(cardRadius), // Rounded corners
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                oneWayFocusNode.requestFocus();
              },
              child: Focus(
                focusNode: oneWayFocusNode,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                    color: oneWayFocusNode.hasFocus ? Palette.lt_green : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "One Way",
                    style: TextStyle(
                      color: oneWayFocusNode.hasFocus ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: halfPadding),
            GestureDetector(
              onTap: () {
                roundTripFocusNode.requestFocus();
              },
              child: Focus(
                focusNode: roundTripFocusNode,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                    color: roundTripFocusNode.hasFocus ? Palette.lt_green : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Round Trip",
                    style: TextStyle(
                      color: roundTripFocusNode.hasFocus ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
          Text(
            "Nationality",
            style: smallTextStyle(Palette.textColor),
          ),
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
    return Column(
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
            Text("Select date", style: mediumTextStyle(Palette.textColor, true)),
          ],
        )
      ],
    );
  }

  Widget arrivalDateSelector() {
    return Visibility(
      visible: roundTripFocusNode.hasFocus,
      child: GestureDetector(
        onTap: () {
          Toastutils.showToast("clicked");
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
                Text("Select date", style: mediumTextStyle(Palette.textColor, true)),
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
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return AirlinesLocationListView(
            type: "from",
            airlinesLocationDetailsList: airlinesLocationDetailsList,
            locationDetailResult: locationDetailResult,
          );
        }));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("From", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfPadding),
          Text("Kathmandu", style: mediumTextStyle(Palette.green, true)),
          Text("(KTM)", style: smallTextStyle(Palette.green))
        ],
      ),
    );
  }

  Widget toSelector() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return AirlinesLocationListView(
            type: "to",
            airlinesLocationDetailsList: airlinesLocationDetailsList,
            locationDetailResult: locationDetailResult,
          );
        }));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "To",
            style: smallTextStyle(Palette.textColor),
          ),
          const SizedBox(height: halfPadding),
          Text(
            "Pokhara",
            style: mediumTextStyle(Palette.green, true),
          ),
          Text(
            "(PKR)",
            style: smallTextStyle(Palette.green),
          )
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
      return "$adultPassengers Adult Passengers, ";
    } else {
      return "";
    }
  }

  String getChildrenPassengers() {
    if (childPassengers > 0) {
      return "$childPassengers Children Passengers";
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
            if (validateInputFields()) {}
          }),
    );
  }

  bool validateInputFields() {
    return true;
  }
}
