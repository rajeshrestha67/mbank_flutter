part of 'localization_bloc.dart';

abstract class LocalizationEvent{}

class LocalizationChanged extends LocalizationEvent {
  final bool isEnglish;

  LocalizationChanged(this.isEnglish);

}