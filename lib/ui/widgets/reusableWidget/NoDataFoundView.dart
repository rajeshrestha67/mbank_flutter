import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NoDataFoundView extends StatelessWidget {
  const NoDataFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Image(
            image: AssetImage("assets/images/noDataFound.png"),
            width: 250,
          ),
          Text(
            AppLocalizations.of(context)!.noDataFound,
            style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 28,
                color: Theme.of(context).textTheme.bodyLarge!.color),
          ),
        ],
      ),
    );
  }
}
