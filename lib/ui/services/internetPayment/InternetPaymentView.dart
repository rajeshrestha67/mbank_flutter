import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../configs/Strings.dart';

class InternetPaymentView extends StatefulWidget {
  final Services services;

  const InternetPaymentView({Key? key, required this.services})
      : super(key: key);

  @override
  State<InternetPaymentView> createState() => _InternetPaymentViewState();
}

class _InternetPaymentViewState extends State<InternetPaymentView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Container(
        width: context.mediaQuery.size.width,
        height: 400,
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dimens.cardRadius)),
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(Dimens.cardRadius),
                        topRight: Radius.circular(Dimens.cardRadius))),
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    CachedNetworkImage(
                      height: 60,
                      width: 60,
                      imageUrl: AppConstants.baseUrl +
                          AppConstants.serviceImage +
                          (widget.services.icon ?? ''),
                      placeholder: (context, url) =>
                          Image.asset('assets/icons/ic_image_placeholder.png'),
                      errorWidget: (context, url, error) =>
                          Image.asset('assets/icons/ic_image_placeholder.png'),
                    ),
                    const SizedBox(width: Dimens.margin),
                    Text(
                      widget.services.service ?? '',
                      style: getMediumHeadingStyle(),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/icons/ic_favourites.png',
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(Dimens.doublePadding),
                child: Column(
                  children: [
                    Text(
                      'Provide username to fetch details and pay respective amount.',
                      style: regularTextStyleColorblack(),
                    ),
                    const SizedBox(
                      height: Dimens.padding,
                    ),
                    usernameField(),
                    SizedBox(
                      height: Dimens.doubleMargin,
                    ),
                    getDetailsBtn(),
                    cancelBtn()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget usernameField() {
    return TextField(
      decoration: inputDecoration("Username"),
    );
  }

  Widget getDetailsBtn() {
    return TextButton(
      onPressed: () {},
      child: Text(
        Strings.getDetails,
      ),
      style: buttonBgWithPrimaryColor(),
    );
  }

  Widget cancelBtn() {
    return TextButton(
      onPressed: () {},
      child: Text(
        Strings.cancel,
      ),
      //style: buttonBgWithPrimaryColor(),
    );
  }
}
