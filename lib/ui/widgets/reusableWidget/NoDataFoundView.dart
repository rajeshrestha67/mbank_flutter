import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

class NoDataFoundView extends StatelessWidget {
  const NoDataFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Image(
            image: AssetImage("assets/images/noDataFound.png"),
            width: 100,
          ),
          Text(
            AppLocalizations.of(context)!.noDataFound,
            style: mediumTextStyle(context.regularTextColor, false),
          ),
        ],
      ),
    );
  }
}
