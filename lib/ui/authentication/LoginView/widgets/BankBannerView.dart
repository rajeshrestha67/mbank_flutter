import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/widgets/BankBannerItemView.dart';

import '../../../../configs/Dimens.dart';
import '../bloc/bankBannerBloc/BankBannerBloc.dart';
import '../bloc/bankBannerBloc/BankBannerState.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return loadBankBanner();
  }

  Widget loadBankBanner() {
    return BlocBuilder<BankBannerBloc, BankBannerState>(
      builder: (context, state) {
        if (state is BankBannerLoadingState) {
          return const CircularProgressIndicator();
        }
        if (state is BankBannerFetchedState) {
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
                      .map((item) => BankBannerItemView(detail: item))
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
