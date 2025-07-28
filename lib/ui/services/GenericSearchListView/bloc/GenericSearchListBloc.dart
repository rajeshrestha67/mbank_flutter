import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Broker/Model/BrokerListResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericState.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/GovernmentProvince/GovernmentProvinceDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDistrict/TrafficDistrictDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklCounter/KuklCounterDetails.dart';
import 'package:mbank_app_flutter/ui/services/ReuseModels/GetDistrictModel/DistrictDetails.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaCountersResponse.dart';
// Updated import

class GenericSearchListBloc<T> extends Bloc<GenericSearchListEvent, GenericApiResponse<List<T>>> {
  final GenericSearchListRepository<T> repository;
  List<T> _allItems = [];

  GenericSearchListBloc({required this.repository}) : super(GenericApiResponse<List<T>>.loading()) {
    on<GenericSelectCounterListFetchEvent>(fetchKhanepaniCounterList);
    on<NeaCounterListFetchEvent>(fetchNeaCounterList);
    on<GenericListSearchEvent>(searchList);
    on<BrokerListFetchEvent>(fetchBrokerList);
    on<GenericSelectMonthListFetchEvent>(fetchMonthList);
    on<DistrictListFetchEvent>(fetchDistrictList);
    on<GovernmentProvinceListFetchEvent>(fetchGovernmentProvinceList);
    on<TrafficDistrictListFetchEvent>(fetchTrafficDistrictList);
    on<KuklCounterFetchEvent>(fetchKuklCounterList);
  }
  List<T> filterItems(List<T> items, String searchText) {
    return items.where((item) {
      if (item is KhanepaniGetCounterResponseDetails) {
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      } else if (item is SelectMonthModelPojo) {
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      } else if (item is NeaCountersDetails) {
        return (item.office?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is BrokerListResponseDetails) {
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is DistrictDetails){
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is GovernmentProvinceDetails){
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is TrafficDistrictDetails){
        return (item.display?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is KuklCounterDetails){
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }
      return false;
    }).toList();
  }
  Future<void> searchList(GenericListSearchEvent event, Emitter<GenericApiResponse<List<T>>> emit) async {
    try {
      final filteredItems = filterItems(_allItems, event.searchText);
      emit(GenericListSuccessState<T>(data: filteredItems));
    } catch (e) {
      emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
    }
  }

/*
  Nea counters
   */
  Future<void> fetchNeaCounterList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is NeaCounterListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());
      try {
        _allItems = await repository.fetchList(ApiConstants.neaCounters,null);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }

  /*
  Khanepani counters,
   */
  Future<void> fetchKhanepaniCounterList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is GenericSelectCounterListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());

      try {
        _allItems = await repository.fetchList(ApiConstants.getKhanepaniCounter,null);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }

  }
  //Khanepani month
  Future<void> fetchMonthList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is GenericSelectMonthListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());

      try {
        _allItems = await repository.monthFetchList();
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
  //Broker list
  Future<void> fetchBrokerList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is BrokerListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());

      try {
        _allItems = await repository.fetchList(ApiConstants.getBrokerList,null);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
  // District List
  Future<void> fetchDistrictList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is DistrictListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());

      try {
        _allItems = await repository.fetchList(ApiConstants.getDistrict,null);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
  //Government Province list
  Future<void> fetchGovernmentProvinceList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is GovernmentProvinceListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());
      var params = {
        'service_identifier': event.serviceIdentifier,
      };
      try {
        _allItems = await repository.fetchList(ApiConstants.getProvince,params);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
  //Government Province list
  Future<void> fetchTrafficDistrictList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is TrafficDistrictListFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());
      var params = {
        'provinceId': event.provinceId,
      };
      try {
        _allItems = await repository.fetchList(ApiConstants.getTrafficDistrict,params);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
  // Kukl Counter List
  Future<void> fetchKuklCounterList(GenericSearchListEvent  event, Emitter<GenericApiResponse<List<T>>> emit) async {
    if(event is KuklCounterFetchEvent){
      emit(GenericApiResponse<List<T>>.loading());

      try {
        _allItems = await repository.fetchList(ApiConstants.kuklCounter,null);
        emit(GenericListSuccessState<T>(data: _allItems));
      } catch (e) {
        emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
      }
    }
  }
}
