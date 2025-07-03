import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesDetailPlanList.dart';

class CgInternetPackagesItemView extends StatelessWidget {
  final CgInternetPackagesDetailPlanList packageDetail;
  const CgInternetPackagesItemView({super.key, required this.packageDetail});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18, // Avatar size
            backgroundColor: Palette.primaryColor, // Background color
            child: Text(
              (packageDetail.planName ?? "").getLetterInitials(), // Using the extension
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(packageDetail.planName ?? '',
                  style: const TextStyle(color: Colors.black),
                ),
                const SizedBox(height: extraSmallPadding,),
                Text("${context.localizations.npr} ${packageDetail.amount ?? ""}",
                  style: const TextStyle(color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
