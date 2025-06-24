import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/LoanDetailResponse.dart';

class LoanBloc extends Bloc<LoanEvent, GlobalApiResponseState> {
  final LoanRepository loanRepository;

  LoanBloc({required this.loanRepository}) : super(const InitialState()) {
    on<FetchLoanDetailEvent>(fetchLoanDetails);
  }

  void fetchLoanDetails(FetchLoanDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    String mPin = await SharedPreferenceManager.getMpin();
    var queryParams = <String, String>{
      'accountNumber': event.accountNumber,
      'mPin': mPin,
    };

    try {
      ApiResult<LoanDetailResponse> apiResult = await loanRepository.getLoanDetails(queryParams);
      apiResult.when(success: (LoanDetailResponse loanDetailResponse) async {
        emitter(LoanDetailFetchSuccessState(data: loanDetailResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
