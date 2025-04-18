import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericIDTypeRespose.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericOccupationResponse.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceReceiveRemit/RemittanceReceiveRemitGeneric/RemittanceReceiveRemitInfo.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServiceProviderResponse.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceState.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/Repository/RemittanceRepository.dart';

class RemittanceBloc extends Bloc<RemittanceEvent,
    GlobalApiResponseState> {
  final RemittanceRepository remittanceRepository;

  RemittanceBloc({required this.remittanceRepository})
      : super(const InitialState()) {
    on<FetechRemittanceServiceProvider>(remittanceServiceProvider);
    on<RemittanceReceiveRemitRequest>(remittanceReceiveRemitDetails);
    on<ImeRemittanceReceiveRemitRequest>(imeRemittanceReceiveRemitDetails);
    on<GenericRemittanceIdTypeRequest>(genericRemittanceIdType);
    on<GenericRemittanceOccupationRequest>(genericRemittanceOccupation);
    on<GenericRemittancePaymentRequest>(genericRemittancePayment);
  }

  remittanceServiceProvider(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechRemittanceServiceProvider) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<RemittanceServiceProviderResponse> apiResult = await remittanceRepository.remittanceServiceProvider(null, null);
        apiResult.when(success: (RemittanceServiceProviderResponse response) async {
          emitter(RemittanceServiceProviderApiSuccessState<RemittanceServiceProviderResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }

  remittanceReceiveRemitDetails(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is RemittanceReceiveRemitRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'controlINo': event.controlNumber,
        'uniqueIdentifier': event.uniqueIdentifier,
      };
      try {
        ApiResult<RemittanceReceiveRemitInfo> apiResult = await remittanceRepository.remittanceReceiveRemit(params, null);
        apiResult.when(success: (RemittanceReceiveRemitInfo response) async {
          emitter(RemittanceReceiveRemitApiSuccessState<RemittanceReceiveRemitInfo>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  imeRemittanceReceiveRemitDetails(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is ImeRemittanceReceiveRemitRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'controlINo': event.controlNumber,
      };
      try {
        ApiResult<DefaultResponse> apiResult = await remittanceRepository.remittanceImeReceiveRemit(params, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(RemittanceReceiveRemitApiSuccessState<DefaultResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  genericRemittanceIdType(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is GenericRemittanceIdTypeRequest) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<RemittanceGenericIdTypeRespose> apiResult = await remittanceRepository.getRemittanceGenericIdType(null, null);
        apiResult.when(success: (RemittanceGenericIdTypeRespose response) async {
          emitter(GenericRemittanceIdTypeApiSuccessState<RemittanceGenericIdTypeRespose>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  genericRemittanceOccupation(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is GenericRemittanceOccupationRequest) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<RemittanceGenericOccupationResponse> apiResult = await remittanceRepository.getRemittanceGenericOccupation(null, null);
        apiResult.when(success: (RemittanceGenericOccupationResponse response) async {
          emitter(GenericRemittanceOccupationApiSuccessState<RemittanceGenericOccupationResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  genericRemittancePayment(RemittanceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is GenericRemittancePaymentRequest) {
      emitter(const ApiLoadingState());
      var bodyParams = {
        'mPin': event.mPin,
        'payoutAccountNumber': event.payoutAccountNumber,
        'receiverName': event.receiverName,
        'senderName':event.senderName,
        'amount':event.amount,
        'agentSessionId': event.agentSessionId,
        'payTokenId':event.payTokenId,
        'refNo':event.refNo,
        'beneficiaryIDType':event.beneficiaryIDType,
        'beneficiaryIDNumber':event.beneficiaryIDNumber,
        'beneficiaryMobileNo': event.beneficiaryMobileNo,
        'wardNo':event.wardNo,
        'address':event.address,
        'district':event.district,
        'beneficiaryOccupation':event.beneficiaryOccupation,
        'beneficiaryDOB':event.beneficiaryDOB,
        'remarks': event.remarks,
        'uniqueIdentifier':event.uniqueIdentifier,
      };

      try {
        ApiResult<DefaultResponse> apiResult = await remittanceRepository.remittanceGenericPayment(null, bodyParams);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(GenericRemittancePaymentApiSuccessState<DefaultResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}