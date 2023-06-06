import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(Strings.favorites),

    );
  }
}
