import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';

class DialogManager {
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
            Text(
              title ?? '',
              style: Get.textTheme.headlineMedium,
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
}
