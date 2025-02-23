import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';

class ExceptionManager {
  void handleError(error) {
    if (error is FetchDataException) {
      DialogManager.showErrorDialog(
        description: error.message,
      );
    } else if (error is BadRequestException) {
      DialogManager.showErrorDialog(
          description: error.message); //change with your suitable dialog
    } /*else if (error is UnauthorisedException) {
      String msg = error.message;
      msg.replaceAll("unauthorized device. ", "");
      DialogManager.showVerificationWarningDialog(
        title: "Verify your device",
        description: msg,
      ); //change with your suitable dialog
    }*/ else if (error is AccessTokenExpiredException) {
      DialogManager.showErrorDialog(
          description: error.message); //change with your suitable dialog
    } else if (error is ApiTimeoutException) {
      DialogManager.showErrorDialog(
          description: error.message); //change with your suitable dialog
    } else if (error is InvalidInputException) {
      DialogManager.showErrorDialog(
        description: error.message,
      ); //change with your suitable dialog
    } else if (error is AppException) {
      DialogManager.showErrorDialog(
          description: error.message); //change with your suitable dialog
    }
  }
}
