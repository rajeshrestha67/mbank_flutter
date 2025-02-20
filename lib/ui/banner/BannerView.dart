import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/ui/banner/BannerItemView.dart';

import '../../configs/Dimens.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/BankBannerRepository.dart';
import 'bloc/BannerBloc.dart';
import 'bloc/BannerEvent.dart';
import 'model/BannerPojo.dart';

class BannerView extends StatefulWidget {
  final String type;
  final String? bannerService;

  const BannerView({
    Key? key,
    required this.type,
    this.bannerService,
  }) : super(key: key);

  @override
  State<BannerView> createState() => _BannerViewState();
}

class _BannerViewState extends State<BannerView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BankBannerRepository>(
            create: (context) => BankBannerRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<GeneralBannerBloc>(
            create: (context) => BannerBloc(
              bankBannerRepository: context.read<BankBannerRepository>(),
            )..add(BannerFetchEvent(
                bannerPojo: BannerPojo(
                    bannerService: widget.bannerService, type: widget.type))),
          )
        ],
        child: banner(context),
      ),
    );
  }

  Widget banner(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<GeneralBannerBloc, ApiResponseState>(
            builder: (context, state) {
          if (state.status == Status.completed) {
            return loadBanner(state.data);
          } else {
            return Container();
          }
        }),
      ],
    );
  }

  Widget loadBanner(List<Detail> bannerDetailList) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: SizedBox(
          height: 130,
          width: MediaQuery.of(context).size.width,
          child: Container(
            decoration: shadowEffect(),
            child: CarouselSlider(
                options: CarouselOptions(
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration: const Duration(milliseconds: 1500),
                  enlargeCenterPage: true,
                  viewportFraction: 1,
                  aspectRatio: 1.0,
                ),
                //carouselController: CarouselController(),
                items: bannerDetailList
                    .map((item) => BannerItemView(detail: item))
                    .toList()),
          )),
    );
  }
}
