part of 'banner_bloc.dart';

abstract class BannerState extends Equatable {
  const BannerState();
}

class BannerLoading extends BannerState {
  @override
  List<Object> get props => [];
}

class BannerLoaded extends BannerState {
  /*final String id;
  final String bankId;*/

  final List<Detail> detail;

  BannerLoaded(this.detail);

  List<Object?> get props => [detail];
}

class BannerNoInternetState extends BannerState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
