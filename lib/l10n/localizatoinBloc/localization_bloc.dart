import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'localization_event.dart';

class LocalizationBloc extends Bloc<LocalizationEvent, Locale> {
  LocalizationBloc() : super(const Locale('en')) {
    on<LocalizationChanged>(_onLocalizationChanged);
  }

  void _onLocalizationChanged(LocalizationChanged event, Emitter<Locale> emit) {
    switch (event.language) {
      case AppLanguage.english:
        emit(const Locale('en'));
        break;
      case AppLanguage.nepali:
        emit(const Locale('ne'));
        break;
    }
  }
}
