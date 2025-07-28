import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/ui/services/Broker/Model/BrokerListResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/GovernmentProvince/GovernmentProvinceDetails.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDistrict/TrafficDistrictDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklCounter/KuklCounterDetails.dart';
import 'package:mbank_app_flutter/ui/services/ReuseModels/GetDistrictModel/DistrictDetails.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaCountersResponse.dart';

class GenericSearchListItem<T> extends StatelessWidget {
  final T item;

  const GenericSearchListItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (item is KhanepaniGetCounterResponseDetails) {
      final details = item as KhanepaniGetCounterResponseDetails;
      return displayView(details.name ?? '');
    } else if (item is SelectMonthModelPojo) {
      final details = item as SelectMonthModelPojo;
      return displayView(details.name ?? '');
    } else if (item is NeaCountersDetails) {
      final details = item as NeaCountersDetails;
      return displayView(details.office ?? '');
    } else if (item is BrokerListResponseDetails) {
      final details = item as BrokerListResponseDetails;
      return displayView(details.name ?? '');
    } else if (item is DistrictDetails){
      final details = item as DistrictDetails;
      return displayView(details.name ?? '');
    }else if (item is GovernmentProvinceDetails){
      final details = item as GovernmentProvinceDetails;
      return displayView(details.name ?? '');
    }else if (item is TrafficDistrictDetails){
      final details = item as TrafficDistrictDetails;
      return displayView(details.display ?? '');
    }else if (item is KuklCounterDetails){
      final details = item as KuklCounterDetails;
      return displayView(details.name ?? '');
    }
    else {
      return const SizedBox.shrink(); // Handle unknown types
    }
  }

  Widget displayView(String name) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18, // Avatar size
            backgroundColor: Palette.primaryColor, // Background color
            child: Text(
              name.getLetterInitials(), // Using the extension
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              name ?? 'No Name',
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget loadImage(String endpoints, double height, double width) {
    return CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: endpoints,
      placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
      errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
    );
  }
}
