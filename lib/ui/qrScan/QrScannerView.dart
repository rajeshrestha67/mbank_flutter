import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/LoadWalletInputView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponseDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/Repository/LoadWalletViewRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/BankTransferView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/FundTransferView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/InterBankTransfer.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/QrPaymentView.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentBloc.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:encrypt/encrypt.dart' as encrypt;

class QrScannerView extends StatefulWidget {
  const QrScannerView({Key? key}) : super(key: key);

  @override
  State<QrScannerView> createState() => _QrScannerViewState();
}

class _QrScannerViewState extends State<QrScannerView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<QrPaymentRepository>(create: (context) => QrPaymentRepository()),
            RepositoryProvider<LoadWalletRespository>(create: (context) => LoadWalletRespository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<QrPaymentBloc>(
                create: (context) => QrPaymentBloc(
                  repository: context.read<QrPaymentRepository>(),
                ),
              ),
              BlocProvider<LoadWalletViewBloc>(
                create: (context) => LoadWalletViewBloc(loadWalletRespository: context.read<LoadWalletRespository>()),
              ),
            ],
            child: const QrScanner(),
          ),
        ),
      ),
    );
  }
}

class QrScanner extends StatefulWidget {
  const QrScanner({super.key});

  @override
  State<QrScanner> createState() => _QrScannerState();
}

class _QrScannerState extends State<QrScanner> with WidgetsBindingObserver {
  final String TAG = "QrScannerView";
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  final MobileScannerController controller = MobileScannerController();
  String? qrCodeResult = '';

  late AppLocalizations localizations;

  bool isScanning = false;
  bool hasPermission = false;

  QPayMerchantDetails? qPayMerchantDetails;

  @override
  void initState() {
    super.initState();
    checkCameraPermission();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    controller?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // print("App lifecycle state changed: $state");
    if (state == AppLifecycleState.resumed) {
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          checkCameraPermission();
        }
      });
    }
  }

  void onPermissionSet(BuildContext context, MobileScannerController ctrl, bool p) {
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No Camera Permission')),
      );
    }
  }
  Future<void> checkCameraPermission() async {
    final status = await Permission.camera.status;

    if (status.isGranted) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            hasPermission = true;
          });
        }
      });
    } else {
      final result = await Permission.camera.request();

      if (result.isGranted) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            setState(() {
              hasPermission = true;
            });
          }
        });
      } else if (result.isPermanentlyDenied || result.isRestricted) {
        _showDialog();
      } else {
        Toastutils.showToast("Camera permission denied");
      }
    }
  }
  void _showDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Camera permission required. Please enable it from settings.',
            style: regularTextStyle(Palette.black, false),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () async {
                await openAppSettings();
                SystemNavigator.pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return MultiBlocListener(
      listeners: [
        BlocListener<QrPaymentBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status == GlobalApiStatus.completed) {
              LoadingDialog.hide(context);
              if (state is QPayDetailFetchApiSuccessState) {
                QPayMerchantDetailResponse response = state.data;
                qPayMerchantDetails = response.qPayMerchantDetails;
                handleResponse(response);
              }
            } else {
              LoadingDialog.hide(context);
              if (state.exception != null) {
                ErrorHandler.handleError(state.exception!); // Handle error properly
              }
            }
          },
        ),
        BlocListener<LoadWalletViewBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
            } else if (state.status == GlobalApiStatus.completed) {
              final loadWalletResponse = state.data as LoadWalletResponse;
              List<LoadWalletResponseDetails> walletList = loadWalletResponse.details ?? [];
              for (var wallet in walletList) {
                if (wallet.name?.toLowerCase() == qPayMerchantDetails?.walletType?.toLowerCase()) {
                  navigateToPage(
                      context,
                      LoadWalletInputView(
                        loadWalletResponseDetails: wallet,
                        qPayMerchantDetails: qPayMerchantDetails,
                      ));
                  break;
                }
              }
            } else if (state.status == GlobalApiStatus.error) {}
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: hasPermission ? openQrCameraView() : const Center(child: Text("No camera access!")),
          // const Center(child: Text("No camera access!")),
        ),
      ),
    );
  }

  Widget openQrCameraView() {
    return Stack(
      children: [
        qrScannerView(),
        Align(
          alignment: Alignment.topCenter,
          child: Column(
            children: [
              backButton(),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  'assets/images/img_coop_logo.png',
                  height: 80,
                  width: 80,
                ),
              ),
              const SizedBox(height: margin),
              Text(
                localizations.pleaseAlignQr_withinTheFrame,
                style: regularTextStyle(Palette.white, false),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SingleChildScrollView(
            child: Column(
              children: [
                loadQrFromGallery(),
                const SizedBox(height: margin),
                const Text(
                  Strings.ourPartners,
                  style: TextStyle(color: Palette.white, fontSize: 16, fontFamily: Strings.fontFamily, fontWeight: FontWeight.normal),
                ),
                const SizedBox(height: 20),
                Image.asset(
                  'assets/images/img_coop_logo.png',
                  height: 60,
                  width: 60,
                ),
                const SizedBox(height: 10),
                Container(
                  width: 180,
                  height: 40,
                  margin: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(color: Palette.white, borderRadius: BorderRadius.all(Radius.circular(4))),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/ic_scan_and_pay.png',
                          height: 20,
                          width: 20,
                          color: Palette.primaryColor,
                        ),
                        const SizedBox(width: halfPadding),
                        Text(
                          localizations.showMyQr,
                          style: TextStyle(color: Palette.primaryColor, fontFamily: Strings.fontFamily, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget qrScannerView() {
    return Stack(
      children: [
        MobileScanner(
          controller: controller,
          fit: BoxFit.cover,
          onDetect: onQRDetect,
        ),
        buildQrOverlay(), // Custom overlay
      ],
    );
  }
  Widget buildQrOverlay() {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        height: MediaQuery.of(context).size.width * 0.6,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }

  backButton() {
    return Align(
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
    );
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller.pause();
      controller.start();
    }
  }

  void onQRDetect(BarcodeCapture capture) async {
    if (isScanning) return;

    final barcode = capture.barcodes.first;
    final String? code = barcode.rawValue;

    if (code == null) return;

    isScanning = true;

    setState(() {
      qrCodeResult = code;
    });

    controller.stop();
    AppLog.i(TAG, "QR Data: $qrCodeResult");

    String? decryptedData = decrypt(qrCodeResult!, AppConstants.clientId);
    AppLog.i(TAG, "Decrypted data: $decryptedData");

    if (decryptedData != null) {
      try {
        Map<String, dynamic> jsonMap = jsonDecode(decryptedData);
        QrPayload qrPayload = QrPayload.fromJson(jsonMap);

        if (context.mounted) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QrPaymentView(
                qrPayload: qrPayload,
                isEteller: true,
              ),
            ),
          ).then((_) {
            isScanning = false;
            controller.start();
          });
        }
      } catch (e) {
        AppLog.e(TAG, "JSON parsing error: $e");
      }
    } else {
      if (context.mounted) {
        context.read<QrPaymentBloc>().add(QrPaymentDetailsFetchEvent(qrCodeResult!));
      }
    }
    isScanning = false;
    controller.start();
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

  Widget loadQrFromGallery() {
    return InkWell(
      onTap: () {
        _pickImageFromGallery();
      },
      child: Container(
        width: 200,
        decoration: strokeBorder(Colors.white, 5),
        child: Row(
          children: [
            const Icon(
              Icons.photo,
              size: 30,
              color: Palette.grey,
            ),
            const SizedBox(width: margin),
            Text(
              localizations.uploadFromGallery,
              style: regularTextStyle(Colors.white, true),
            )
          ],
        ),
      ),
    );
  }

  String? decrypt(String rawText, String secretKey) {
    try {
      // Ensure the key is 16 characters long by repeating and truncating
      secretKey = (secretKey + secretKey).substring(0, 16);
      final keyBytes = utf8.encode(secretKey);
      final iv = encrypt.IV(Uint8List.fromList(keyBytes));
      final encrypter = encrypt.Encrypter(encrypt.AES(encrypt.Key(Uint8List.fromList(keyBytes)), mode: encrypt.AESMode.cbc));

      final decrypted = encrypter.decrypt64(rawText, iv: iv);
      return decrypted;
    } catch (e) {
      print('Decryption error: $e');
      return null;
    }
  }

  void handleResponse(QPayMerchantDetailResponse response) {
    if (response.qPayMerchantDetails != null) {
      controller.stop();
      QPayMerchantDetails qPayMerchantDetails = response.qPayMerchantDetails!;
      if (qPayMerchantDetails.bankTransfer != null && qPayMerchantDetails.bankTransfer!) {
        navigateToPage(context, InterBankTransfer(qPayMerchantDetails: qPayMerchantDetails));
      } else if (qPayMerchantDetails.internalFundTransfer != null && qPayMerchantDetails.internalFundTransfer!) {
        navigateToPage(context, FundTransferView(qPayMerchantDetails: qPayMerchantDetails));
      } else if (qPayMerchantDetails.loadWallet != null && qPayMerchantDetails.loadWallet!) {
        context.read<LoadWalletViewBloc>().add(FetchLoadWalletEvent());
      } else {
        Toastutils.showToast("service: " + "Fone Pay");
      }
    }
  }
}
