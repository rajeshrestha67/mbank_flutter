import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/PassengerDetailPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/PassengerNationalitySelectorView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/PassengerTitleSelectorView.dart';

class PassengerDetailInputView extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;
  PassengerDetailPojo passengerDetailPojo;

  PassengerDetailInputView({super.key, required this.passengerDetailPojo, required this.flightRequestPojo});

  @override
  State<PassengerDetailInputView> createState() => _PassengerDetailInputViewState();
}

class _PassengerDetailInputViewState extends State<PassengerDetailInputView> {
  List<String> titleList = ["Mr.", "Mrs."];
  String? title;
  AirlinesNationalityDetails? nationalityDetails;

  @override
  void initState() {
    super.initState();
    nationalityDetails = widget.flightRequestPojo.nationalityDetails;
    widget.passengerDetailPojo.nationality = nationalityDetails;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Enter ${widget.passengerDetailPojo.passengerType} ${widget.passengerDetailPojo.index} details",
            style: regularTextStyle(Palette.textColor, true),
          ),
          const SizedBox(height: padding),
          Row(
            children: [
              Expanded(
                  child: GestureDetector(
                onTap: showTitleSelectorView,
                child: AppSpinner(title: (title != null) ? title ?? "" : "Title"),
              )),
              const SizedBox(width: padding),
              Expanded(
                  child: GestureDetector(
                onTap: showNationalitySelectorView,
                child: AppSpinner(title: (nationalityDetails != null) ? nationalityDetails?.nationalityName ?? "" : "Nationality"),
              )),
            ],
          ),
          const SizedBox(height: padding),
          contactNameField(),
          const SizedBox(height: padding),
          remarksField()
        ],
      ),
    );
  }

  void showTitleSelectorView() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
      ),
      builder: (context) {
        return PassengerTitleSelectorView(
          titleSelected: (title) {
            setState(() {
              this.title = title;
              (title.toLowerCase() != "title") ? widget.passengerDetailPojo.title = this.title : " ";
            });
          },
        );
      },
    );
  }

  void showNationalitySelectorView() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
      ),
      builder: (context) {
        return PassengerNationalitySelectorView(
          itemSelected: (nationality) {
            setState(() {
              widget.passengerDetailPojo.nationality = nationality;
            });
          },
          nationalityList: widget.flightRequestPojo.nationalityList ?? [],
        );
      },
    );
  }

  Widget contactNameField() {
    return AppTextField(
      label: "Full Name",
      controller: widget.passengerDetailPojo.fullNameController,
      keyboardType: TextInputType.text,
      formFieldKey: widget.passengerDetailPojo.fullNameKey,
      maxLines: 1,
      onChanged: (value) {
        widget.passengerDetailPojo.fullName = value;
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Name is Required";
        }
        return null;
      },
    );
  }

  Widget remarksField() {
    return AppTextField(
      label: "Remarks",
      controller: widget.passengerDetailPojo.remarksController,
      keyboardType: TextInputType.text,
      formFieldKey: widget.passengerDetailPojo.remarksKey,
      maxLines: 1,
      onChanged: (value) {
        widget.passengerDetailPojo.remarks = value;
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Remarks is required";
        }
        return null;
      },
    );
  }
}
