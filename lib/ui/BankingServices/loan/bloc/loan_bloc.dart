import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/LoanDetailResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/ScheduleLoanDetailResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementResponse.dart';

class LoanBloc extends Bloc<LoanEvent, GlobalApiResponseState> {
  final LoanRepository loanRepository;

  LoanBloc({required this.loanRepository}) : super(const InitialState()) {
    on<FetchLoanDetailEvent>(fetchCustomerLoanDetails);
    on<FetchLoanStatementEvent>(fetchLoanStatement);
    on<FetchLoanScheduleEvent>(fetchLoanSchedule);
    on<FetchScheduleLoanDetailEvent>(fetchScheduledLoanDetails);
  }

  void fetchCustomerLoanDetails(FetchLoanDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    String mPin = await SharedPreferenceManager.getMpin();
    var queryParams = <String, String>{
      'accountNumber': event.accountNumber,
      'mPin': mPin,
    };

    try {
      ApiResult<LoanDetailResponse> apiResult = await loanRepository.getCustomerLoanDetails(queryParams);
      apiResult.when(success: (LoanDetailResponse loanDetailResponse) async {
        emitter(LoanDetailFetchSuccessState(data: loanDetailResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchLoanStatement(FetchLoanStatementEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    String? mPin = await SharedPreferenceManager.getMpin();
    try {
      var paramsArgs = {
        'accountNumber': event.selectedAccountNumber,
        'fromDate': event.fromDate,
        'toDate': event.toDate,
        'mPin': mPin,
        'pdf': true,
      };
      ApiResult<LoanStatementResponse> apiResult = await loanRepository.getLoanStatement(paramsArgs);
      apiResult.when(success: (LoanStatementResponse loanStatementResponse) async {
        emitter(FetchLoanStatementSuccessState(data: loanStatementResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchLoanSchedule(FetchLoanScheduleEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    String? mPin = await SharedPreferenceManager.getMpin();
    try {
      var paramsArgs = {
        'accountNumber': event.selectedAccountNumber,
        'mPin': mPin,
      };
      ApiResult<LoanScheduleResponse> apiResult = await loanRepository.getLoanSchedule(paramsArgs);
      apiResult.when(success: (LoanScheduleResponse loanScheduleResponse) async {
        emitter(FetchLoanScheduleSuccessState(data: loanScheduleResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchScheduledLoanDetails(FetchScheduleLoanDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    String mPin = await SharedPreferenceManager.getMpin();
    var queryParams = <String, String>{
      'accountNumber': event.accountNumber,
      'mPin': mPin,
    };

    try {
      ApiResult<ScheduleLoanDetailResponse> apiResult = await loanRepository.getScheduledLoanDetails(queryParams);
      apiResult.when(success: (ScheduleLoanDetailResponse loanDetailResponse) async {
        emitter(FetchScheduledLoanDetailSuccessState(data: loanDetailResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
