// import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/FooterBannerResponse.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../network/repository/BankBannerRepository.dart';
import '../../decoration/TextStyleManager.dart';
import '../bloc/BannerBloc.dart';
import '../bloc/BannerEvent.dart';
import '../model/BannerPojo.dart';
import 'FooterBannerItemView.dart';

class FooterBannerView extends StatefulWidget {
  final String type;
  final String? bannerService;

  const FooterBannerView({
    Key? key,
    required this.type,
    this.bannerService,
  }) : super(key: key);

  @override
  State<FooterBannerView> createState() => _FooterBannerViewState();
}

class _FooterBannerViewState extends State<FooterBannerView> {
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
          BlocProvider<FooterBannerBloc>(
            create: (context) => BannerBloc(
              bankBannerRepository: context.read<BankBannerRepository>(),
            )..add(FooterBannerFetchEvent(
                bannerPojo: BannerPojo(
                    bannerService: widget.bannerService, type: widget.type))),
          ),
        ],
        child: banner(context),
      ),
    );
  }

  Widget banner(BuildContext context) {
    return BlocBuilder<FooterBannerBloc, ApiResponseState>(
        builder: (context, state) {
      if (state.status == Status.completed) {
        return loadFooterBanner(state.data);
      } else {
        return Container();
      }
    });
  }

  Widget loadFooterBanner(List<FooterBannerDetail> bannerDetailList) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      color: Theme.of(context).colorScheme.onBackground,
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "mBank Special Promo",
              style: mediumHeadingStyle(textColor!),
            ),
            const SizedBox(height: 8,),
            SizedBox(
              height: 130,
              width: MediaQuery.of(context).size.width,
              child: Container(
                // decoration: shadowEffect(),
                child: CarouselSlider(
                    options: CarouselOptions(
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 3),
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 1500),
                      enlargeCenterPage: true,
                      viewportFraction: 1,
                      aspectRatio: 1.0,
                    ),
                   // carouselController: CarouselController(),
                    items: bannerDetailList
                        .map((item) => FooterBannerItemView(detail: item))
                        .toList()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
