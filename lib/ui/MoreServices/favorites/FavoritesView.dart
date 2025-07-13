import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(AppLocalizations.of(context)!.favorites),

      ),
    );
  }
}
