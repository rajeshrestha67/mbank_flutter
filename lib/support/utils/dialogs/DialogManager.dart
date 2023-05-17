import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';

import '../../RouteContants.dart';

class DialogManager {
  //only used to show warning dialog when new login
  static void showVerificationWarningDialog({
    String title = "Info",
    String description = "Information",
  }) {
    Get.dialog(Dialog(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.padding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/ic_error.png",
              height: 50,
              width: 50,
              color: Palette.errorColor,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              title ?? '',
              style: Get.textTheme.headlineSmall,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              description ?? '',
              style: Get.textTheme.bodyMedium,
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(
                    NavigationService.navigatorKey.currentContext!,
                    RouteConstants.otpVerification);
              },
              child: const Text("ok"),
            )
          ],
        ),
      ),
    ));
  }

  static void showErrorDialog({
    String title = "Error",
    String description = "Some thing went wrong",
  }) {
    Get.dialog(Dialog(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.padding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/ic_error.png",
              height: 50,
              width: 50,
              color: Palette.errorColor,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              title ?? '',
              style: Get.textTheme.headlineSmall,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              description ?? '',
              style: Get.textTheme.bodyMedium,
            ),
            TextButton(
              onPressed: () {
                /* if(Get.isDialogOpen) {
                  Get.back();
                }*/
                Get.back();
              },
              child: const Text("ok"),
            )
          ],
        ),
      ),
    ));
  }

  static void showInfoDialogWithAction({
    String title = "Error",
    String description = "Some thing went wrong",
    required VoidCallback callback,
  }) {
    Get.dialog(Dialog(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.padding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/ic_error.png",
              height: 50,
              width: 50,
              color: Palette.errorColor,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              title ?? '',
              style: Get.textTheme.headlineSmall,
            ),
            const SizedBox(
              height: Dimens.margin,
            ),
            Text(
              description ?? '',
              style: Get.textTheme.bodyMedium,
            ),
            TextButton(
              onPressed: callback,
              child: const Text("ok"),
            )
          ],
        ),
      ),
    ));
  }
}
