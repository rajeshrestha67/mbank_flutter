import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/onBoarding/pojo/OnBoardingData.dart';

class OnBoardingInstance extends StatelessWidget {
  final OnBoardingData onBoardingData;

  const OnBoardingInstance({Key? key, required this.onBoardingData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Material(
        child: Column(
      children: <Widget>[
        Stack(
          children: [
            Opacity(
              opacity: 0.3,
              child: Container(
                height: height * 0.5,
                color: Palette.primaryColor,
              ),
            ),
            Center(
              child: Image.asset(
                onBoardingData.image,
                height: height * 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          onBoardingData.title,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        const Padding(padding: EdgeInsets.all(16)),
        Text(onBoardingData.description),
      ],
    ));
  }
}
