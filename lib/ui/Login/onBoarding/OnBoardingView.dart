import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/Login/onBoarding/OnBoardingInstance.dart';
import 'package:mbank_app_flutter/ui/Login/onBoarding/pojo/OnBoardingData.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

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
          title: AppLocalizations.of(context)!.bankTransfer,
          description: AppLocalizations.of(context)!.bankTransferDesc,
          image: 'assets/images/onboarding3.png'),
      OnBoardingData(
          title: AppLocalizations.of(context)!.loadWalletFunds,
          description: AppLocalizations.of(context)!.loadWalletFundsDesc,
          image: 'assets/images/onboarding1.png'),
      OnBoardingData(
          title: AppLocalizations.of(context)!.scanAndPay,
          description: AppLocalizations.of(context)!.scanPayDesc,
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
                    padding: const EdgeInsets.symmetric(
                        vertical: padding, horizontal: padding),
                    child: GestureDetector(
                      child: Text(
                          AppLocalizations.of(context)!.skip,
                        style: const TextStyle(
                            color: Palette.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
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
                  onTap: () {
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
                  child: CustomButton(
                    titleName: currentPage == pages.length - 1
                        ? AppLocalizations.of(context)!.letStart
                        : AppLocalizations.of(context)!.next,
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
