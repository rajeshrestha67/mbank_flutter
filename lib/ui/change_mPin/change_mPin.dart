import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../custom/CustomEditTextField/AppTextField.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../custom/customButton/CustomProceedButton.dart';
import '../widgets/reusableWidget/custom_text_field.dart';

class ChangeMPin extends StatefulWidget {
  const ChangeMPin({super.key});

  @override
  State<ChangeMPin> createState() => _ChangeMPinState();
}

class _ChangeMPinState extends State<ChangeMPin> {
  final oldMPinController = TextEditingController();
  bool oldMinError = false;
  FocusNode oldMPinFocusNode = FocusNode();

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
                          AppLocalizations.of(context)!.enterYourOldPin),
                      const SizedBox(height: 8),
                      labelAndMPin(
                          AppLocalizations.of(context)!.enterYourNewPin),
                      const SizedBox(height: 8),
                      labelAndMPin(
                          AppLocalizations.of(context)!.reTypeYourNewPin),
                      const SizedBox(height: 16),
                      CustomProceedButton(
                          titleName: AppLocalizations.of(context)!.submit),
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

  Widget labelAndMPin(String labelText) {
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
          controller: oldMPinController,
          hasError: oldMinError,
          maxLines: 1,
          errorText: oldMinError ? "Empty Old mPin" : "",
          onChanged: (value) {
            oldMinError = value;
            setState(() {
              oldMinError = false;
            });
          },
        ),
      ],
    );
  }
}
