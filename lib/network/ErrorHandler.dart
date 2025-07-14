import 'dart:ui';

import '../support/exceptions/AppException.dart';
import '../support/utils/dialogs/DialogManager.dart';

class ErrorHandler {
  static void handleError(
      AppException exception, {
        VoidCallback? onDismiss,
      }) {
    if (exception is FetchDataException) {
      DialogManager.showErrorDialog(
        description: exception.message,
        onDismiss: onDismiss,
      );
    } else if (exception is BadRequestException) {
      DialogManager.showErrorDialog(
        description: exception.message,
        onDismiss: onDismiss,
      );
    }
    // else if (exception is UnauthorisedException) {
    //   String msg = exception.message.replaceAll("unauthorized device. ", "");
    //   DialogManager.showVerificationWarningDialog(
    //     title: "Verify your device",
    //     description: msg,
    //   );
    // }
    else if (exception is AccessTokenExpiredException) {
      DialogManager().accessTokenExpiredDialog();
    } else if (exception is ApiTimeoutException || exception is InvalidInputException) {
      DialogManager.showErrorDialog(
        description: exception.message,
        onDismiss: onDismiss,
      );
    } else {
      DialogManager.showErrorDialog(
        description: exception.message,
        onDismiss: onDismiss,
      );
    }
  }
}
