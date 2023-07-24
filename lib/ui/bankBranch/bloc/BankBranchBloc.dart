

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankBranchResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BankBannerRepository.dart';
import 'package:mbank_app_flutter/network/repository/BankBranchRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/bankBranch/bloc/BankBranchEvent.dart';

import '../../../network/base/ApiResult.dart';
import '../../../support/exceptions/AppException.dart';

class BankBranchBloc extends Bloc<BankBranchEvent,ApiResponseState>{
  final BankBranchRepository bankBranchRepository;

  BankBranchBloc({required this.bankBranchRepository})
:super(ApiResponseState.loading("")){
    on<BankBranchRequest>(getBankBranchDetails);
}
  getBankBranchDetails(BankBranchEvent event,Emitter<ApiResponseState> emitter)async{
    emitter(ApiResponseState.loading("loading..."));
    try{
      Map<String, String>params={
        'client':AppConstants.clientId
      };
      ApiResult<BankBranchResponse>bankBranchResponse=await bankBranchRepository.getBankBranch(params);
      bankBranchResponse.when(success: (BankBranchResponse bankBranchResponse) async {
        emitter(ApiResponseState.completed(bankBranchResponse));
      },
          failure: (AppException ex)async{
            emitter(ApiResponseState.error(ex));

      });
    }on AppException catch (e){
      emitter(ApiResponseState.error(e));
    }
    }

}
