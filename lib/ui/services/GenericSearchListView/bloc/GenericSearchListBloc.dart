import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericState.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';
// Updated import

class GenericSearchListBloc<T> extends Bloc<GenericSearchListEvent, GenericApiResponse<List<T>>> {
  final GenericSearchListRepository<T> repository;
  List<T> _allItems = [];

  GenericSearchListBloc({required this.repository}) : super(GenericApiResponse<List<T>>.loading()) {
    on<GenericSelectCounterListFetchEvent>(_counterfetchList);
    on<GenericListSearchEvent>(_searchList);
    on<GenericSelectMonthListFetchEvent>(_monthfetchList);
  }
  Future<void> _searchList(GenericListSearchEvent event, Emitter<GenericApiResponse<List<T>>> emit) async {
    try {
      final filteredItems = _filterItems(_allItems, event.searchText);
      emit(GenericListSuccessState<T>(data: filteredItems));
    } catch (e) {
      emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
    }
  }

  Future<void> _counterfetchList(GenericSelectCounterListFetchEvent event, Emitter<GenericApiResponse<List<T>>> emit) async {
    emit(GenericApiResponse<List<T>>.loading());

    try {
      _allItems = await repository.fetchList();
      emit(GenericListSuccessState<T>(data: _allItems));
    } catch (e) {
      emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
    }
  }
  Future<void> _monthfetchList(GenericSelectMonthListFetchEvent event, Emitter<GenericApiResponse<List<T>>> emit) async {
    emit(GenericApiResponse<List<T>>.loading());

    try {
      _allItems = await repository.monthFetchList();
      emit(GenericListSuccessState<T>(data: _allItems));
    } catch (e) {
      emit(GenericApiResponse<List<T>>.error(exception: e is AppException ? e : AppException("")));
    }
  }

  // SelectMonthModelPojo

  List<T> _filterItems(List<T> items, String searchText) {
    return items.where((item) {
      if (item is KhanepaniGetCounterResponseDetails) {
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }else if (item is SelectMonthModelPojo){
        return (item.name?.toLowerCase() ?? '').contains(searchText.toLowerCase());
      }
      return false;
    }).toList();
  }
}