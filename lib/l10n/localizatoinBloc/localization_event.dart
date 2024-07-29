part of 'localization_bloc.dart';

enum AppLanguage { english, nepali }

abstract class LocalizationEvent {}

class LocalizationChanged extends LocalizationEvent {
  final AppLanguage language;

  LocalizationChanged(this.language);
}
