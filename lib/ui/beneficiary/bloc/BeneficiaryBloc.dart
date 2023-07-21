

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';

import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/exceptions/AppException.dart';
import 'BeneficiaryEvent.dart';

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, ApiResponseState>{

  final BeneficiaryRepository beneficiaryRepository;

  BeneficiaryBloc({required this.beneficiaryRepository})
  :super(ApiResponseState.loading("")){
    on<BeneficiaryRequest>(getBeneficiary);
  }

  getBeneficiary(BeneficiaryEvent event,Emitter<ApiResponseState> emitter)async{
      emitter(ApiResponseState.loading("loading..."));
      try{
        Map<String, String> params={
          'client': AppConstants.clientId
        };
        ApiResult<BeneficiaryResponse> beneficiaryResponse=await beneficiaryRepository.getBeneficiary(params);
        beneficiaryResponse.when(success: (BeneficiaryResponse beneficiaryResponse) async{
          emitter(ApiResponseState.completed(beneficiaryResponse));
        }, failure: (AppException ex)async{
          emitter(ApiResponseState.error(ex));
        });
      }on AppException catch (e){
        emitter(ApiResponseState.error(e));
      }


  }

  //
  // final BeneficiaryRepository beneficiaryRepository;
  // BeneficiaryBloc({required this.beneficiaryRepository}):super(ApiResponseState.loading("")){
  //   on<>()
  // }

}