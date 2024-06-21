import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/login_view_redesign.dart';
import 'package:mbank_app_flutter/ui/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/coop/ContactCoopScreen.dart';
import 'package:mbank_app_flutter/ui/onBoarding/OnBoardingView.dart';
import 'package:mbank_app_flutter/ui/splash/SplashScreen.dart';

import '../ui/authentication/LoginView/LoginScreen.dart';
import '../ui/authentication/signUpView/SignUpView.dart';
import '../ui/dashboard/Dashboard.dart';
import 'RouteContants.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case RouteConstants.home:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      /*case '/messageDetailScreen':
        if (args is Message) {
          return MaterialPageRoute(
              builder: (_) => MessageDetailScreen(message: args));
        } else {
          return _errorRoute();
        }


        case RouteConstants.discoverItemDetail:
        var discover = settings.arguments as Discover;
        return MaterialPageRoute(
            builder: (_) => DiscoverItemDetail(discover: discover));
        */

      case RouteConstants.walkThrough:
        return MaterialPageRoute(builder: (_) => const OnBoardingView());

      case RouteConstants.signUpView:
        return MaterialPageRoute(builder: (_) => const SignUpView());

      case RouteConstants.loginView:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RouteConstants.loginViewRedesign:
        return MaterialPageRoute(builder: (_) => const LoginScreenRedesign());

      case RouteConstants.dashboard:
        return MaterialPageRoute(builder: (_) => const Dashboard());

      case RouteConstants.contactCoop:
        return MaterialPageRoute(builder: (_) => const CoopContactScreen());

      case RouteConstants.otpVerification:
        return MaterialPageRoute(builder: (_) => const OtpVerificationView());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: const Center(
          child: Text('Error'),
        ),
      );
    });
  }
}

//Call from class
// Navigator.of(context).pushNamed('/messageDetailScreen', arguments: "send
// your object here");
