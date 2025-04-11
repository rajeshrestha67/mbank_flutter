import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class RequestRemitView extends StatefulWidget {
  const RequestRemitView({Key? key}) : super(key: key);

  @override
  State<RequestRemitView> createState() => _RequestRemitViewState();
}

class _RequestRemitViewState extends State<RequestRemitView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.white,
      child: const Center(
        child: Text(
          'RequestRemitView Details Page',style: TextStyle(
          color: Palette.textColor,fontWeight:FontWeight.bold,fontSize: 25
        ),
        ),
      ),
    );
  }
}
