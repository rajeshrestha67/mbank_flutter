import 'package:flutter/material.dart';

class QRScanSuccessView extends StatefulWidget {
  const QRScanSuccessView({Key? key}) : super(key: key);

  @override
  State<QRScanSuccessView> createState() => _QRScanSuccessViewState();
}

class _QRScanSuccessViewState extends State<QRScanSuccessView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height:MediaQuery.of(context).size.height,
          width:MediaQuery.of(context).size.width,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: Column(
                    children:  [
                      const SizedBox(
                        height: 40,
                      ),
                      Image.asset('assets/images/img_coop_logo.png',height: 30,width: 30,),
                      const SizedBox(
                        height: 20,
                      ),
                      Text('Fonpay Pasal name')
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
