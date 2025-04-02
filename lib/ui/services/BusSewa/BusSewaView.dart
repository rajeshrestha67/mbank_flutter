import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class BusSewaView extends StatefulWidget {
  final Services services;
  const BusSewaView({super.key, required this.services});

  @override
  State<BusSewaView> createState() => _BusSewaViewState();
}

class _BusSewaViewState extends State<BusSewaView> {

  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool amountError = false;
  final amountKey = GlobalKey<FormFieldState>();

  bool remarksError = false;
  final remarksKey = GlobalKey<FormFieldState>();

  String groupValue = 'Day';

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body:SafeArea(child: formView())
    );
  }
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: "Bus Sewa"),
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
        SizedBox(height: margin),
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
        // Navigator.push(context, MaterialPageRoute(builder: (context) {
        //   return AirlinesLocationListView(
        //     type: "from",
        //     airlinesLocationDetailsList: airlinesLocationDetailsList,
        //     locationDetailResult: locationDetailResult,
        //   );
        // }));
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
        // Navigator.push(context, MaterialPageRoute(builder: (context) {
        //   return AirlinesLocationListView(
        //     type: "to",
        //     airlinesLocationDetailsList: airlinesLocationDetailsList,
        //     locationDetailResult: locationDetailResult,
        //   );
        // }));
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
  Widget dateSelectionView(){
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        departureDateSelector(),
      ],
    );
  }
  Widget departureDateSelector() {
    return Column(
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
            Text("Select date", style: mediumTextStyle(Palette.textColor, true)),
          ],
        )
      ],
    );
  }
  Widget selectDaysView() {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Palette.primaryColor,  // Background color
            borderRadius: BorderRadius.circular(10),  // Corner radius, adjust the value as needed
          ),
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),  // Optional: Add some padding around the text
          child: Text(
            "Tomorrow",
            style: semiMediumTextStyle(Palette.white, false),
          ),
        ),
        SizedBox(width: halfMargin,),
        Container(
          decoration: BoxDecoration(
            color: Palette.primaryColor,  // Background color
            borderRadius: BorderRadius.circular(10),  // Corner radius, adjust the value as needed
          ),
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),  // Optional: Add some padding around the text
          child: Text(
            "Day after tomorrow",
            style: semiMediumTextStyle(Palette.white, false),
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
          groupValue = value;
        });
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<String>(
            value: value,
            groupValue: groupValue,
            onChanged: (String? newValue) {
              setState(() {
                groupValue = newValue!;
              });
            },
          ),
          Text(value, style: TextStyle(fontSize: 14)), // Clickable text
        ],
      ),
    );
  }
}
