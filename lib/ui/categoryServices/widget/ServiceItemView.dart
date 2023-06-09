import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';

import '../../../configs/Palette.dart';
import '../../../support/ConfigConstants/AppConstants.dart';

class ServiceItemView extends StatelessWidget {
  final Services service;

  const ServiceItemView({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String imageUrl = AppConstants.baseUrl +
        AppConstants.serviceImage +
        (service.icon ?? '');
    print('image url $imageUrl');
    return Container(
      height: 90,
      width: 90,
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(
                imageUrl,
                height: 50,
                width: 50,
              ),
            ),
          ),
          Text(service.service ?? '',
          maxLines: 2,
          )
        ],
      ),
    );
  }
}
