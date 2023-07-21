

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BankBranchRepository.dart';
import 'package:mbank_app_flutter/ui/bankBranch/bloc/BankBranchEvent.dart';

class BankBranchBloc extends Bloc<BankBranchEvent,ApiResponseState>{
  final BankBranchRepository bankBranchRepository;

  BankBranchBloc({required this.bankBranchRepository})
:super(ApiResponseState.loading("")){
    on<BankBranchRequest>(getBankBranchDetails);
}
  getBankBranchDetails(BankBranchEvent event,Emitter<ApiResponseState> emitter)async{

}
}