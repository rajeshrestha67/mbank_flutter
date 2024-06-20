import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/onBoarding/OnBoardingInstance.dart';
import 'package:mbank_app_flutter/ui/onBoarding/pojo/OnBoardingData.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({Key? key}) : super(key: key);

  @override
  State<OnBoardingView> createState() => _OnBoardingView();
}

class _OnBoardingView extends State<OnBoardingView> {
  PageController controller = PageController(initialPage: 0, keepPage: true);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<OnBoardingData> onBoardingData = <OnBoardingData>[
      OnBoardingData(
          title: 'Bank Transfer',
          description:
              'Safe and Secure way to \ntransfer money throughout \nfinancial organizations.',
          image: 'assets/images/onboarding3.png'),
      OnBoardingData(
          title: 'Load Wallet & Funds',
          description:
              'Quickly refill your digital wallet while \nrunning low or transfer Funds into \nyour accounts',
          image: 'assets/images/onboarding1.png'),
      OnBoardingData(
          title: 'Scan & Pay',
          description:
              'Scan QR code and pay for \nitems you buy without any \nworries',
          image: 'assets/images/onboarding2.png')
    ];

    final pages = List.generate(onBoardingData.length,
        (index) => OnBoardingInstance(onBoardingData: onBoardingData[index]));

    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              SizedBox(
                height: height * .8,
                child: PageView.builder(
                  controller: controller,
                  // itemCount: pages.length,
                  itemBuilder: (_, index) {
                    return pages[index % pages.length];
                  },
                ),
              ),
              SmoothPageIndicator(
                controller: controller,
                count: pages.length,
                effect: ExpandingDotsEffect(
                    dotHeight: 10,
                    dotWidth: 10,
                    activeDotColor: Palette.accentColor
                    // strokeWidth: 5,
                    ),
              ),
              const SizedBox(height: 20),
              Hero(
                tag: 'button',
                child: GestureDetector(
                  child: Text(
                    'Skip',
                    style: TextStyle(
                        color: Palette.primaryColor,
                        fontWeight: FontWeight.bold),
                  ).animate().fade(duration: 500.ms),
                  onTap: () {
                    SharedPreferenceManager.setWalkthroughShown(true);
                    Navigator.pushNamed(context, RouteConstants.signUpView);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
