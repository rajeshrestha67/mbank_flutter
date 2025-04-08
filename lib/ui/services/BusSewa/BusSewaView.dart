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
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaSearchList/BusSewaSearchLocationView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaTrip/BusSewaTripsView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaLocationResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaBloc.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaEvent.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaState.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/Repository/BusSewaRespository.dart';

class BusSewaView extends StatefulWidget {
  final Services services;
  const BusSewaView({super.key, required this.services});

  @override
  State<BusSewaView> createState() => _BusSewaViewState();
}

class _BusSewaViewState extends State<BusSewaView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
      child: MultiRepositoryProvider(
        providers: [RepositoryProvider<BusSewaRepository>(create: (context) => BusSewaRepository())],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<BusSewaBloc>(
              create: (context) {
                final bloc = BusSewaBloc(
                  busSewaRepository: context.read<BusSewaRepository>(),
                );
                bloc.add(BusSewaLocationRequest());
                return bloc;
              },
            )
          ],
          child: BusSewaViews(services: widget.services),
        ),
      ),
    ));
  }
}

class BusSewaViews extends StatefulWidget {
  final Services services;
  const BusSewaViews({super.key, required this.services});

  @override
  State<BusSewaViews> createState() => _BusSewaViewsState();
}

class _BusSewaViewsState extends State<BusSewaViews> {

  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  List<String> busLocationList = [];
  String fromLocation = "Kathmandu";
  String toLocation = "Pokhara";

  DateTime? selectDate;

  String shiftDay = 'Day';

  @override
  Widget build(BuildContext context) {
    return BlocListener<BusSewaBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            if (state is BusSewaLocationApiSuccessState) {
              LoadingDialog.hide(context);
              BusSewaLocationResponse response = state.data;
              busLocationList = response.details ?? [];
            }
            if (state is BusSewaTripsApiSuccessState){
              LoadingDialog.hide(context);
              BusSewaTripResponse response = state.data;
              final busSewaRepo = BusSewaRequestPojo(
                services: widget.services,
                fromLocation: fromLocation,
                  toLocation: toLocation,
                date: DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1)
              );
              navigateToPage(context, BusSewaTripsView(
                busSewaTripDetails: response.details ?? [],
                busSeweRequestPojo: busSewaRepo,
              )
              );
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
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.services.service),
        Padding(
          padding:
          const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(extraSmallPadding),
                      child: SingleChildScrollView(child: inputFormView()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: margin),
        CachedNetworkImage(
          imageUrl: "${AppConstants.baseUrl}${AppConstants.serviceImage}${widget.services.icon}" ?? "",
          height: 60,
          width: 60,
          color: Palette.primaryColor,
          placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
          errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
        ),
        SizedBox(height: margin),
        Text(
            "Search Bus",
            style: ltMediumTextStyle(Palette.primaryColor),
        ),
        SizedBox(height: margin),
        Text(
          "Fill in the details below to search for a list of available buses",
          style: ltMediumTextStyle(Palette.primaryColor),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: margin),
        SearchDestinationView(),
        SizedBox(height: margin),
        SelectShiftView(),
        proceedBtn()
      ],
    );
  }

  Widget SearchDestinationView(){
    return Card(
      child: Padding(
        padding: EdgeInsets.all(halfMargin),
        child: Container(
          width: double.infinity,
          child: Column(
              crossAxisAlignment:  CrossAxisAlignment.start,
              children: [
                Text(
                  "Search Destinations",
                  textAlign: TextAlign.start,
                  style: semiMediumTextStyle(Palette.black,false),
                ),
                SizedBox(height: margin,),
                locationSelectionView(),
                SizedBox(height: margin,),
                dateSelectionView(),
                SizedBox(height: margin,),
                selectDaysView()
              ],
          ),
        ),
      ),
    );
  }

  Widget locationSelectionView() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      fromSelector(),
      Image.asset(
        "assets/icons/ic_bus.png",
        height: 40,
        width: 40,
        color: Palette.orange,
      ),
      toSelector(),
    ]);
  }

  Widget fromSelector() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return  BusSewaSearchLocationView(
            type: "From",
            busSewaLocationDetailsList: busLocationList,
            locationDetailResult: locationDetailResult,
          );
        }));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("From", style: smallTextStyle(Palette.textColor)),
          const SizedBox(height: halfPadding),
          (fromLocation == "") ?
          Text("Kathmandu", style: mediumTextStyle(Palette.primaryColor, true)) : Text(fromLocation, style: mediumTextStyle(Palette
              .primaryColor, true)),
        ],
      ),
    );
  }
  void locationDetailResult(String type, String location) {
    setState(() {
      if (type == "From") {
        fromLocation = location;
      } else {
        toLocation = location;
      }
    });
  }

  Widget toSelector() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return  BusSewaSearchLocationView(
            type: "To",
            busSewaLocationDetailsList: busLocationList,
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
          (toLocation == "") ?
          Text("Pokhara", style: mediumTextStyle(Palette.primaryColor, true)) : Text(toLocation, style: mediumTextStyle(Palette
              .primaryColor, true)),
        ],
      ),
    );
  }
  Widget dateSelectionView(){
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        departureDateSelector(),
      ],
    );
  }
  Widget departureDateSelector() {
    return GestureDetector(
      onTap: () async{
        DateTime currentDate = DateTime.now();
        DateTime? pickedDate = await context.selectDate(firstDate: currentDate);

        setState(() {
          selectDate = pickedDate;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Select Date", style: smallTextStyle(Palette.textColor)),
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
              (selectDate == null)
                  ? Text("Select date", style: mediumTextStyle(Palette.textColor, true))
                  : Text(DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
                  style: mediumTextStyle(Palette.textColor, true)),
            ],
          )
        ],
      ),
    );
  }
  Widget selectDaysView() {
    return Row(
      children: [
        GestureDetector(
          onTap: (){
            DateTime currentDate = DateTime.now().add(Duration(days: 1));
            setState(() {
              selectDate = currentDate;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Palette.primaryColor,  // Background color
              borderRadius: BorderRadius.circular(10),  // Corner radius, adjust the value as needed
            ),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),  // Optional: Add some padding around the text
            child: Text(
              "Tomorrow",
              style: regularTextStyle(Palette.white,false),
            ),
          ),
        ),
        SizedBox(width: halfMargin,),
        GestureDetector(
          onTap: (){
            DateTime currentDate = DateTime.now().add(Duration(days: 2));
            setState(() {
              selectDate = currentDate;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Palette.primaryColor,  // Background color
              borderRadius: BorderRadius.circular(10),  // Corner radius, adjust the value as needed
            ),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),  // Optional: Add some padding around the text
            child: Text(
              "Day after tomorrow",
              style: regularTextStyle(Palette.white, false),
            ),
          ),
        )
      ],
    );
  }
  Widget SelectShiftView() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(halfMargin),
        child: Container(
          width: double.infinity,
          child: Column(
            crossAxisAlignment:  CrossAxisAlignment.start,
            children: [
              Text(
                "Select Shift",
                textAlign: TextAlign.start,
                style: semiMediumTextStyle(Palette.black,false),
              ),
              SizedBox(height: margin,),
              SelectShift()
            ],
          ),
        ),
      ),
    );
  }
  Widget SelectShift(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildRadioOption("Day"),
        SizedBox(width: 8), // Adjust spacing between options
        _buildRadioOption("Night"),
        SizedBox(width: 8),
        _buildRadioOption("Both"),
      ],
    );
  }
  Widget _buildRadioOption(String value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          shiftDay = value;
        });
      },
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        children: [
          Radio<String>(
            value: value,
            groupValue: shiftDay,
            onChanged: (String? newValue) {
              setState(() {
                shiftDay = newValue!;
              });
            },
          ),
          Text(value, style: regularTextStyle(Palette.black, false)),
        ],
      ),
    );
  }
  Widget proceedBtn() {
    return Padding(
      padding: const EdgeInsets.all(margin),
      child: AppButton(
          text: context.localizations.proceed,
          onPressed: () {
            if (validateInputFields()) {
              context.read<BusSewaBloc>().add(BusSewaTripsRequest(
                  fromSector: fromLocation,
                  toSector: toLocation,
                  departureDate: DateTimeUtility.getFormatedDate(selectDate!, DateTimeUtility.FORMAT_1),
                  shift: shiftDay)
              );
            }
          }),
    );
  }
  bool validateInputFields() {
    if (selectDate == null) {
      Toastutils.showToast("Please select trip date");
      return false;
    }
    return true;
  }
}
