import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/KhanepaniCounterEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/KhanepaniCounterState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/Repository/KhanepaniCounterRespository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';

class KhanepaniCounterListBloc extends Bloc<KhanepaniCounterListEvent, GlobalApiResponseState> {
  final KhanepaniCounterRepository khanepaniCounterRepository;
  List<KhanepaniGetCounterResponseDetails> _allFilteredSearch = []; // Store all banks

  KhanepaniCounterListBloc({required this.khanepaniCounterRepository})
      : super(const InitialState()) {
    on<KhanepaniCounterListFetch>(fetchCounterList);

    on<KhanepaniCounterListSearch>(filterCounter);
  }

  filterCounter(KhanepaniCounterListSearch event, Emitter<GlobalApiResponseState> emitter) async {
    print("SearchBloc ${event.searchText}");
    final filteredSearch = _allFilteredSearch
        .where((searchText) => (searchText.name?.toLowerCase() ?? '')
        .contains(event.searchText.toLowerCase()))
        .toList();
    emitter(KhanepaniCounterListApiSuccessState(
      data: filteredSearch, message: '',));
  }

  fetchCounterList(KhanepaniCounterListEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KhanepaniCounterListFetch) {
      emitter(const ApiLoadingState());

      try {
        ApiResult<KhanepaniGetCounterResponse> apiResult = await khanepaniCounterRepository.getKhanepaniCounterList(null,null);
        apiResult.when(success: (KhanepaniGetCounterResponse response) async {
          _allFilteredSearch = response.details ?? [];
          emitter(KhanepaniCounterListApiSuccessState(
            data: _allFilteredSearch, message: '',));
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