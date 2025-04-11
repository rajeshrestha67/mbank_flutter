// import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
//
// enum LoadWalletStatus { loading, completed, error, initial }
//
// abstract class LoadWalletInputState<T> {
//   final LoadWalletStatus status;
//   final String message;
//   final AppException? exception;
//   final T? data;
//
//   const LoadWalletInputState({
//     required this.status,
//     this.message = '',
//     this.exception,
//     this.data,
//   });
// }
//
// class InitialState extends LoadWalletInputState<void> {
//   const InitialState() : super(status: LoadWalletStatus.initial);
// }
//
// class ApiLoadingState<T> extends LoadWalletInputState<T> {
//   const ApiLoadingState({String message = 'Loading...'})
//       : super(status: LoadWalletStatus.loading, message: message);
// }
//
// class ValidationApiSuccessState<T> extends LoadWalletInputState<T> {
//   const ValidationApiSuccessState({
//     T? data,
//     String message = 'Validation successful.',
//   }) : super(status: LoadWalletStatus.completed, message: message, data: data);
// }
//
// class PaymentApiSuccessState<T> extends LoadWalletInputState<T> {
//   const PaymentApiSuccessState({
//     T? data,
//     String message = 'Payment successful.',
//   }) : super(status: LoadWalletStatus.completed, message: message, data: data);
// }
//
// class ApiErrorState extends LoadWalletInputState<void> {
//   ApiErrorState({AppException? exception})
//       : super(
//     status: LoadWalletStatus.error,
//     message: exception?.message ?? 'Error! Please try again.',
//     exception: exception ?? AppException('Error! Please try again.'),
//   );
// }


import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ValidationApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ValidationApiSuccessState({
    T? data,
    String message = 'Validation successful.',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class PaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  const PaymentApiSuccessState({
    T? data,
    String message = 'Payment successful.',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}