import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

import '../../../configs/Dimens.dart';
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
      padding: const EdgeInsets.all(padding),
      child: Container(
        width: context.mediaQuery.size.width,
        height: 400,
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cardRadius)),
          child: Column(
            children: [
              Container(
                decoration:  BoxDecoration(
                    color: Palette.primaryColor,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(cardRadius),
                        topRight: Radius.circular(cardRadius))),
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
                    const SizedBox(width: margin),
                    Text(
                      widget.services.service ?? '',
                      style: mediumHeadingStyle(Palette.textColor),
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
                padding: const EdgeInsets.all(doublePadding),
                child: Column(
                  children: [
                    Text(
                      'Provide username to fetch details and pay respective amount.',
                      style: regularTextStyle(Palette.textColor,false),
                    ),
                    const SizedBox(
                      height: padding,
                    ),
                    usernameField(),
                    const SizedBox(
                      height: doubleMargin,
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
      decoration: inputDecoration("Username", false, "some error"),
    );
  }

  Widget getDetailsBtn() {
    return TextButton(
      onPressed: () {},
      child: const Text(
        Strings.getDetails,
      ),
      style: btnStyleWithPrimaryColor(),
    );
  }

  Widget cancelBtn() {
    return TextButton(
      onPressed: () {},
      child: const Text(
        Strings.cancel,
      ),
      //style: buttonBgWithPrimaryColor(),
    );
  }
}
