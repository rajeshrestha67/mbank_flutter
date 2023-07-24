

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';

import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/exceptions/AppException.dart';
import 'BeneficiaryEvent.dart';

mixin GetBeneficiaryBloc on Bloc<BeneficiaryEvent,ApiResponseState>{}
mixin AddBeneficiaryBloc on Bloc<BeneficiaryEvent,ApiResponseState>{}
mixin UpdatedBeneficiaryBloc on Bloc<BeneficiaryEvent,ApiResponseState>{}
mixin DeleteBeneficiaryBloc on Bloc<BeneficiaryEvent,ApiResponseState>{}

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, ApiResponseState>
with GetBeneficiaryBloc,AddBeneficiaryBloc,UpdatedBeneficiaryBloc,DeleteBeneficiaryBloc{

  final BeneficiaryRepository beneficiaryRepository;

  BeneficiaryBloc({required this.beneficiaryRepository})
  :super(ApiResponseState.loading("")){
    on<BeneficiaryRequest>(getBeneficiary);
    on<AddBeneficiary>(addBeneficiary);
    // on<UpdateBeneficiary>();
    // on<DeleteBeneficiary>();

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

  addBeneficiary(BeneficiaryEvent event,Emitter<ApiResponseState> emitter)async{

      emitter(ApiResponseState.loading("loading..."));
      try {
        Map<String, String> params = {
          'client': AppConstants.clientId
        };
        ApiResult<
            BeneficiaryResponse> beneficiaryResponse = await beneficiaryRepository
            .getBeneficiary(params);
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