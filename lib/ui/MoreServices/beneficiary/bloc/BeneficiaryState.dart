import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

//fetch
class BeneficiaryFetchSuccessState<T> extends GlobalApiResponseState<T> {
  BeneficiaryFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

//add
class BeneficiaryAddSuccessState<T> extends GlobalApiResponseState<T> {
  BeneficiaryAddSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

//delete
class BeneficiaryDeleteSuccessState<T> extends GlobalApiResponseState<T> {
  BeneficiaryDeleteSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

//update
class BeneficiaryUpdateSuccessState<T> extends GlobalApiResponseState<T> {
  BeneficiaryUpdateSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}//update


class BeneficiarySearchState<T> extends GlobalApiResponseState<T> {
  BeneficiarySearchState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
