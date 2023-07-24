import 'package:equatable/equatable.dart';

import '../model/BannerPojo.dart';

abstract class BannerEvent extends Equatable {
  const BannerEvent();
}

class BannerFetchEvent extends BannerEvent {
  final BannerPojo bannerPojo;

  BannerFetchEvent({required this.bannerPojo});

  @override
  List<Object?> get props => [];
}

class FooterBannerFetchEvent extends BannerEvent {
  final BannerPojo bannerPojo;

  FooterBannerFetchEvent({required this.bannerPojo});

  @override
  List<Object?> get props => [];
}
