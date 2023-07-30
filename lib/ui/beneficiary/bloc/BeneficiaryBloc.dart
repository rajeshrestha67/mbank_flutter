import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';

import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/exceptions/AppException.dart';
import 'BeneficiaryEvent.dart';

mixin GetBeneficiaryBloc on Bloc<BeneficiaryEvent, ApiResponseState> {}
mixin AddBeneficiaryBloc on Bloc<BeneficiaryEvent, ApiResponseState> {}
mixin DeleteBeneficiaryBloc on Bloc<BeneficiaryEvent, ApiResponseState> {}
mixin UpdatedBeneficiaryBloc on Bloc<BeneficiaryEvent, ApiResponseState> {}

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, ApiResponseState>
    with GetBeneficiaryBloc, AddBeneficiaryBloc, DeleteBeneficiaryBloc, UpdatedBeneficiaryBloc{
  final BeneficiaryRepository beneficiaryRepository;

  BeneficiaryBloc({required this.beneficiaryRepository})
      : super(ApiResponseState.loading("")) {
    on<BeneficiaryRequest>(getBeneficiary);
    on<AddBeneficiary>(addBeneficiary);
    on<DeleteBeneficiary>(deleteBeneficiary);
    on<UpdateBeneficiary>(updateBeneficiary);
  }

  getBeneficiary(
      BeneficiaryRequest event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    try {
      Map<String, String> params = {'client': AppConstants.clientId};
      ApiResult<BeneficiaryResponse> beneficiaryResponse =
          await beneficiaryRepository.getBeneficiary(params);
      beneficiaryResponse.when(
          success: (BeneficiaryResponse beneficiaryResponse) async {
        emitter(ApiResponseState.completed(beneficiaryResponse));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  addBeneficiary(
      AddBeneficiary event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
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
      ApiResult<BeneficiaryResponse> beneficiaryResponse =
          await beneficiaryRepository.addBeneficiary(beneficiaryDetails);
      beneficiaryResponse.when(
          success: (BeneficiaryResponse beneficiaryResponse) async {
        emitter(ApiResponseState.completed(beneficiaryResponse));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  deleteBeneficiary(
      DeleteBeneficiary event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    var beneficiaryId = {'benificiaryId': event.id};
    try {
      ApiResult<BeneficiaryResponse> beneficiaryResponse =
          await beneficiaryRepository.deleteBeneficiary(beneficiaryId);
      beneficiaryResponse.when(
          success: (BeneficiaryResponse beneficiaryResponse) async {
        emitter(ApiResponseState.completed(beneficiaryResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  updateBeneficiary(
      UpdateBeneficiary event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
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
      ApiResult<BeneficiaryResponse> beneficiaryResponse =
      await beneficiaryRepository.updateBeneficiary(beneficiaryDetails);
      beneficiaryResponse.when(
          success: (BeneficiaryResponse beneficiaryResponse) async {
            emitter(ApiResponseState.completed(beneficiaryResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
