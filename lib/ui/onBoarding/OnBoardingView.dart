import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';
import 'package:mbank_app_flutter/ui/onBoarding/OnBoardingInstance.dart';
import 'package:mbank_app_flutter/ui/onBoarding/pojo/OnBoardingData.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../configs/Dimens.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({Key? key}) : super(key: key);

  @override
  State<OnBoardingView> createState() => _OnBoardingView();
}

class _OnBoardingView extends State<OnBoardingView> {
  PageController controller = PageController(initialPage: 0, keepPage: true);
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        currentPage = controller.page!.round();
      });
    });
  }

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
              Stack(
                alignment: Alignment.topRight,
                children: [
                  SizedBox(
                    height: height * .8,
                    child: PageView.builder(
                      controller: controller,
                      itemCount: pages.length,
                      itemBuilder: (_, index) {
                        return pages[index % pages.length];
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: padding, horizontal: padding),
                    child: GestureDetector(
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                            color: Palette.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      onTap: () {
                        SharedPreferenceManager.setWalkthroughShown(true);
                        Navigator.pushNamed(context, RouteConstants.signUpView);
                      },
                    ),
                  ),
                ],
              ),
              SmoothPageIndicator(
                controller: controller,
                count: pages.length,
                effect: ExpandingDotsEffect(
                    dotHeight: 7,
                    dotWidth: 7,
                    activeDotColor: Palette.accentColor
                  // strokeWidth: 5,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: GestureDetector(
                  onTap: (){
                    if (currentPage == pages.length - 1) {
                      SharedPreferenceManager.setWalkthroughShown(true);
                      Navigator.pushNamed(context, RouteConstants.signUpView);
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  child: CustomProceedButton(
                    titleName: currentPage == pages.length - 1 ? "Let's Start" : "Next",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}
