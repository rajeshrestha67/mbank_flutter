import 'package:flutter_bloc/flutter_bloc.dart';

import 'DataFetchState.dart';

class DataFetchBlocEvent {}

class GetDataEvent extends DataFetchBlocEvent {}



class DataFetchBloc<T> extends Bloc<DataFetchBlocEvent, DataFetchState<T>> {

  DataFetchBloc(Future<T> Function() futureFunction)
      : super(DataFetchInitial()) {
    on<GetDataEvent>((event, emit) async {
      try {
        emit(DataFetchLoading());
        final data = await futureFunction();
        emit(DataFetchLoaded(data));
      } catch (err) {
        emit(DataFetchError(err));
      }
    });

    onCreate();
  }

  void onCreate() {
    add(GetDataEvent());
  }
}
