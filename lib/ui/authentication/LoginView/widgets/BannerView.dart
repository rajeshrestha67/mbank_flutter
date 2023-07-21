import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/BannerItemView.dart';

import '../../../../configs/Dimens.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../network/repository/BankBannerRepository.dart';
import '../bloc/bannerBloc/BannerBloc.dart';
import '../bloc/bannerBloc/BannerEvent.dart';

class BannerView extends StatelessWidget {
  final String type;

  const BannerView({Key? key, required this.type}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BankBannerRepository>(
            create: (context) => BankBannerRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<BannerBloc>(
            create: (context) => BannerBloc(
              bankBannerRepository: context.read<BankBannerRepository>(),
            )..add(BannerFetchEvent()),
          ),
        ],
        child: Banner(),
      ),
    );
  }
}

class Banner extends StatefulWidget {
  const Banner({Key? key}) : super(key: key);

  @override
  State<Banner> createState() => _BannerState();
}

class _BannerState extends State<Banner> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannerBloc, ApiResponseState>(builder: (context, state) {
      if (state.status == Status.loading) {
        return const CircularProgressIndicator();
      } else if (state.status == Status.completed) {
        return loadBanner(state.data);
      } else if (state.status == Status.error) {
        return Container(
          child: Text("unable to load banner"),
        );
      } else {
        return Container(
          child: Text("unable to load banner"),
        );
      }
    });
  }

  Widget loadBanner(List<Detail> bannerDetailList) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: SizedBox(
        height: 170,
        child: CarouselSlider(
            options: CarouselOptions(
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 2000),
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: 2.0,
            ),
            carouselController: CarouselController(),
            items: bannerDetailList
                .map((item) => BannerItemView(detail: item))
                .toList()),
      ),
    );
  }
}
