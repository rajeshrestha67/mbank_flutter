import 'package:equatable/equatable.dart';

abstract class QrMerchantViewBlocEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class FetchAllQrMerchantDetailsEvent extends QrMerchantViewBlocEvent {
  final int page;
  final String merchant;

  FetchAllQrMerchantDetailsEvent({required this.page, required this.merchant});

  @override
  List<Object?> get props => [];
}