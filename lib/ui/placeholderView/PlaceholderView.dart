import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../configs/Palette.dart';
import '../custom/appToolbar/AppToolbar.dart';

class PlaceholderView extends StatelessWidget {
  const PlaceholderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(child: Text('This service is coming soon')),
    );
  }
}
