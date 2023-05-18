import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/BannerItemView.dart';

import '../../../../configs/Dimens.dart';
import '../bloc/bannerBloc/BannerBloc.dart';
import '../bloc/bannerBloc/BannerState.dart';

class BannerView extends StatelessWidget {
  const BannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return loadBanner();
  }

  Widget loadBanner() {
    return BlocBuilder<BannerBloc, BannerState>(
      builder: (context, state) {
        if (state is BannerLoadingState) {
          return const CircularProgressIndicator();
        }
        if (state is BannerFetchedState) {
          List<Detail> bankBannerItemList = state.bannerResponse.detail;
          return Padding(
            padding: const EdgeInsets.all(Dimens.padding),
            child: SizedBox(
              height: 170,
              child: CarouselSlider(
                  options: CarouselOptions(
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration:
                        const Duration(milliseconds: 2000),
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                    aspectRatio: 2.0,
                  ),
                  carouselController: CarouselController(),
                  items: state.bannerResponse.detail
                      .map((item) => BannerItemView(detail: item))
                      .toList()),
            ),
          );
        }
        return const Text("some flag");
      },
    );
  }
}

/*
child: ListView.separated(
itemBuilder: (context, index) {
return BankBannerItemView(
detail: state.bannerResponse.detail[index],
);
},
scrollDirection: Axis.horizontal,
separatorBuilder: (_, __) => const SizedBox(width: 20),
itemCount: state.bannerResponse.detail.length,
),
*/
