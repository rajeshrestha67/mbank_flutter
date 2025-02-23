import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import 'QrScanSucessView.dart';

class QrScannerView extends StatefulWidget {
  const QrScannerView({Key? key}) : super(key: key);

  @override
  State<QrScannerView> createState() => _QrScannerViewState();
}

class _QrScannerViewState extends State<QrScannerView> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String? qrCodeResult = '';

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No Camera Permission')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            QRView(
              key: qrKey,
              onQRViewCreated: onQRViewCreated,
              overlay: QrScannerOverlayShape(
                borderColor: Colors.red,
                cutOutSize: MediaQuery.of(context).size.width * 0.6,
                borderRadius: 0,
                borderWidth: 0,
                borderLength: 0,
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context, true);
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(padding),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: Palette.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Expanded(child: SizedBox()),
                        Expanded(
                          child: Image.asset(
                            'assets/images/img_coop_logo.png',
                            height: 60,
                            width: 60,
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              _pickImageFromGallery();
                            },
                            child: const Icon(
                              Icons.photo_library_rounded,
                              size: 40,
                              color: Palette.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    Strings.scanQrForPayment,
                    style: TextStyle(
                        color: Palette.white,
                        fontSize: 18,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.normal),
                  ),
                ],
              ),
            ),
            ourPartnerView(),
          ],
        ),
      ),
    );
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  void onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        qrCodeResult = scanData.code;
      });
      controller.pauseCamera();
      Fluttertoast.showToast(msg: '$qrCodeResult');
      Fluttertoast.showToast(msg: 'Qr Scan Success');
      Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const QRScanSuccessView()));
    });
  }

  void _pickImageFromGallery() async {
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      qrCodeResult = pickedFile.path;
      // Use the imagePath to process the selected image
      // For example, you can decode the QR code from the image
    }
  }

  Widget ourPartnerView() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(),
            const Text(
              Strings.ourPartners,
              style: TextStyle(
                  color: Palette.white,
                  fontSize: 16,
                  fontFamily: Strings.fontFamily,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(
              height: 20,
            ),
            Image.asset(
              'assets/images/img_coop_logo.png',
              height: 60,
              width: 60,
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 40,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Palette.primaryColor,
                  borderRadius: const BorderRadius.all(Radius.circular(12))),
              child: const Center(
                child: Text(
                  Strings.showMyQr,
                  style: TextStyle(
                      color: Palette.white,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.bold,
                      fontSize: 14),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
