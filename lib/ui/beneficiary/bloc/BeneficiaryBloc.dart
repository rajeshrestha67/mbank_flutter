import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/beneficiary/bloc/BeneficiaryState.dart';

import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/exceptions/AppException.dart';
import 'BeneficiaryEvent.dart';

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, GlobalApiResponseState> {
  final BeneficiaryRepository beneficiaryRepository;

  List<BeneficiaryDetails> allBeneficiaryList = [];

  BeneficiaryBloc({required this.beneficiaryRepository}) : super(const InitialState()) {
    on<BeneficiaryFetchEvent>(getBeneficiary);
    on<AddBeneficiary>(addBeneficiary);
    on<UpdateBeneficiary>(updateBeneficiary);
    on<DeleteBeneficiary>(deleteBeneficiary);
    on<BeneficiaryListSearch>(filterBeneficiary);
  }

  getBeneficiary(BeneficiaryEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is BeneficiaryFetchEvent) {
      emitter(const ApiLoadingState());
      try {
        Map<String, String> params = {'client': AppConstants.clientId};

        ApiResult<BeneficiaryResponse> beneficiaryResponse = await beneficiaryRepository.getBeneficiary(params);
        beneficiaryResponse.when(success: (BeneficiaryResponse beneficiaryResponse) async {
          allBeneficiaryList = beneficiaryResponse.details ?? [];
          emitter(BeneficiaryFetchSuccessState<List<BeneficiaryDetails>>(data: allBeneficiaryList));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  addBeneficiary(BeneficiaryEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is AddBeneficiary) {
      emitter(const ApiLoadingState());
      var beneficiaryDetails = {
        'id': event.beneficiaryDetails.id,
        'name': event.beneficiaryDetails.name,
        'accountNumber': event.beneficiaryDetails.accountNumber,
        'bankName': event.beneficiaryDetails.bankName,
        'bankBranchName': event.beneficiaryDetails.bankBranchName,
        'branchCode': event.beneficiaryDetails.branchCode,
        'bankId': event.beneficiaryDetails.bankId,
        'bankBranchId': event.beneficiaryDetails.bankBranchId,
        'beneficiaryFlag': event.beneficiaryDetails.beneficiaryFlag,
      };
      try {
        ApiResult<BeneficiaryResponse> beneficiaryResponse = await beneficiaryRepository.addBeneficiary(beneficiaryDetails);
        beneficiaryResponse.when(success: (BeneficiaryResponse beneficiaryResponse) async {
          allBeneficiaryList = beneficiaryResponse.details ?? [];
          emitter(BeneficiaryAddSuccessState<List<BeneficiaryDetails>>(data: allBeneficiaryList));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  deleteBeneficiary(BeneficiaryEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is DeleteBeneficiary) {
      emitter(const ApiLoadingState());
      var beneficiaryId = {'benificiaryId': event.id};
      try {
        ApiResult<BeneficiaryResponse> beneficiaryResponse = await beneficiaryRepository.deleteBeneficiary(beneficiaryId);
        beneficiaryResponse.when(success: (BeneficiaryResponse beneficiaryResponse) async {
          allBeneficiaryList = beneficiaryResponse.details ?? [];
          emitter(BeneficiaryDeleteSuccessState<List<BeneficiaryDetails>>(data: allBeneficiaryList));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  updateBeneficiary(BeneficiaryEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is UpdateBeneficiary) {
      emitter(const ApiLoadingState());
      var beneficiaryDetails = {
        'id': event.beneficiaryDetails.id,
        'name': event.beneficiaryDetails.name,
        'accountNumber': event.beneficiaryDetails.accountNumber,
        'bankName': event.beneficiaryDetails.bankName,
        'bankBranchName': event.beneficiaryDetails.bankBranchName,
        'branchCode': event.beneficiaryDetails.branchCode,
        'bankId': event.beneficiaryDetails.bankId,
        'bankBranchId': event.beneficiaryDetails.bankBranchId,
        'beneficiaryFlag': event.beneficiaryDetails.beneficiaryFlag,
      };

      try {
        ApiResult<BeneficiaryResponse> beneficiaryResponse = await beneficiaryRepository.updateBeneficiary(beneficiaryDetails);
        beneficiaryResponse.when(success: (BeneficiaryResponse beneficiaryResponse) async {
          allBeneficiaryList = beneficiaryResponse.details ?? [];
          emitter(BeneficiaryUpdateSuccessState<List<BeneficiaryDetails>>(data: allBeneficiaryList));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  filterBeneficiary(BeneficiaryEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is BeneficiaryListSearch) {
      AppLog.e("Beneficiary", event.searchText);
      final filteredBeneficiaryList =
          allBeneficiaryList.where((beneficiary) => (beneficiary.name?.toLowerCase() ?? '').contains(event.searchText.toLowerCase())).toList();
      emitter(BeneficiarySearchState<List<BeneficiaryDetails>>(data: filteredBeneficiaryList));
    }
  }
}
