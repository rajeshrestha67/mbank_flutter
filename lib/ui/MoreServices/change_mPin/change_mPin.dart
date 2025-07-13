import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';

class ChangeMPin extends StatefulWidget {
  const ChangeMPin({super.key});

  @override
  State<ChangeMPin> createState() => _ChangeMPinState();
}

class _ChangeMPinState extends State<ChangeMPin> {
  final oldMPinController = TextEditingController();
  final newMPinController = TextEditingController();
  final reEnterMPinController = TextEditingController();

  bool oldMPinError = false;
  bool newMPinError = false;
  bool reEnterMPinError = false;

  FocusNode oldMPinFocusNode = FocusNode();
  FocusNode newMPinFocusNode = FocusNode();
  FocusNode reEnterMPinFocusNode = FocusNode();

  String oldMPinErrorMessage = '';

  bool oldMOinValidation(String oldMPin){
    if (oldMPin.isEmpty) {
      oldMPinErrorMessage = "Empty Old mPin Field";
      return false;
    } else if (oldMPin.length < 4 && oldMPin.length > 4) {
      oldMPinErrorMessage = "Enter valid MPin";
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(titleName: 'Change MPin'),
            Padding(
              padding: const EdgeInsets.only(
                left: padding,
                top: padding,
                right: padding,
                bottom: 65,
              ),
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                        spreadRadius: 2, blurRadius: 2, color: Colors.black12)
                  ],
                  borderRadius: BorderRadius.circular(20.0),
                  color: Palette.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      labelAndMPin(
                        AppLocalizations.of(context)!.enterYourOldPin,
                        oldMPinController,
                        oldMPinError,
                      ),
                      const SizedBox(height: 8),
                      labelAndMPin(
                        AppLocalizations.of(context)!.enterYourNewPin,
                        newMPinController,
                        newMPinError,
                      ),
                      const SizedBox(height: 8),
                      labelAndMPin(
                        AppLocalizations.of(context)!.reTypeYourNewPin,
                        reEnterMPinController,
                        reEnterMPinError,
                      ),
                      const SizedBox(height: 16),
                      CustomButton(
                        titleName: AppLocalizations.of(context)!.submit,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget labelAndMPin(
      String labelText, TextEditingController controller, bool errorMPin) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelText),
        const SizedBox(
          height: 8,
        ),
        AppTextField(
          label: "XXXX",
          keyboardType: TextInputType.number,
          controller: controller,
          hasError: errorMPin,
          maxLines: 1,
          errorText: errorMPin ? oldMPinErrorMessage : "",
          onChanged: (value) {
            errorMPin = value;
            setState(() {
              errorMPin = false;
            });
          },
        ),
      ],
    );
  }
}
