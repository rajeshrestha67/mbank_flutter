import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';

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
    return const Text('Interent payment view');
  }
}
