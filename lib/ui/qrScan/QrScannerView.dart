import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image/image.dart' as img;
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/RouteObserverHelper.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/LoadWalletInputView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponseDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/Repository/LoadWalletViewRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/BankTransferView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/FundTransferView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/InterBankTransfer.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeState.dart';
import 'package:mbank_app_flutter/ui/qrScan/QrScannerImagesItemView.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrScanPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/QrPaymentView.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentBloc.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mobile_scanner/mobile_scanner.dart' as mobile_scanner;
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
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<QrPaymentRepository>(create: (context) => QrPaymentRepository()),
            RepositoryProvider<LoadWalletRespository>(create: (context) => LoadWalletRespository()),
            RepositoryProvider<HomeRepository>(create: (context) => HomeRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<QrPaymentBloc>(
                create: (context) => QrPaymentBloc(
                  repository: context.read<QrPaymentRepository>(),
                ),
              ),
              BlocProvider<LoadWalletViewBloc>(
                create: (context) => LoadWalletViewBloc(
                    loadWalletRespository: context.read<LoadWalletRespository>(),
                ),
              ),
              BlocProvider<HomeBloc>(
                  create: (context) => HomeBloc(
                    homeRepository: context.read<HomeRepository>(),
                  )..add(FetchBankingService())),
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

class _QrScannerState extends State<QrScanner> with WidgetsBindingObserver, RouteAware{
  List<BankingServiceDetails> bankingServiceList = [];
  final String TAG = "QrScannerView";
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  final MobileScannerController controller = MobileScannerController();
  String? qrCodeResult = '';

  late AppLocalizations localizations;

  bool isScanning = false;
  bool hasPermission = false;

  QPayMerchantDetails? qPayMerchantDetails;
  QrPayload? qrPayload;

  @override
  void initState() {
    super.initState();
    checkCameraPermission();
    WidgetsBinding.instance.addObserver(this);
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    RouteObserverHelper.subscribe(this, context);
  }
  @override
  void didPopNext() {
    // Called when only coming BACK to this screen
    isScanning = false;
    controller.start();
  }
  @override
  void dispose() {
    controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    RouteObserverHelper.unsubscribe(this);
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
        BlocListener<HomeBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status == GlobalApiStatus.completed) {
              LoadingDialog.hide(context);
              if (state is BankingServiceSuccessState) {
                if (state.data is List<BankingServiceDetails>) {
                  setState(() {
                    var data = state.data as List<BankingServiceDetails>;
                    bankingServiceList = data
                        .where((bankingService) => bankingService.type == "qrIcon")
                        .where((bankingService) => bankingService.status == "Active")
                        .toList();
                  });
                }
              }
            } else {
              LoadingDialog.hide(context);
              if (state.exception != null) {
                isScanning = false;
                controller.start();
              }
            }
          },
        ),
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
                ErrorHandler.handleError(
                  state.exception!,
                  onDismiss: () {
                    isScanning = false;
                    controller.start();
                  },
                );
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
              LoadWalletResponseDetails? matchedWallet;
              try {
                matchedWallet = walletList.firstWhere(
                      (wallet) =>
                  wallet.name?.toLowerCase() == qPayMerchantDetails?.walletType?.toLowerCase(),
                );
              } catch (_) {
                Fluttertoast.showToast(msg: "Service not available !!");
                isScanning = false;
                controller.start();
                matchedWallet = null;
              }
              if (matchedWallet != null) {
                navigateToPage(
                  context,
                  LoadWalletInputView(
                    loadWalletResponseDetails: matchedWallet,
                    qPayMerchantDetails: qPayMerchantDetails,

                  ),
                );
              }

            } else if (state.status == GlobalApiStatus.error) {
              ErrorHandler.handleError(
                state.exception!,
                onDismiss: () {
                  isScanning = false;
                  controller.start();
                },
              );
            }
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
                loadQrImageList(),
                // Image.asset(
                //   'assets/images/img_coop_logo.png',
                //   height: 60,
                //   width: 60,
                // ),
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
  Widget loadQrImageList() {
    if (bankingServiceList.isEmpty) return const SizedBox.shrink();

    return Center(
      child: SizedBox(
        height: 60,
        // width: 100,
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: bankingServiceList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 1,
            childAspectRatio: 0.5,// / 3,
          ),
          itemBuilder: (BuildContext context, int index) {
            return QrScannerImagesItemView(bankingServiceDetails: bankingServiceList[index]);
          },
        ),
      ),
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
        width: MediaQuery.of(context).size.width * 0.55,
        height: MediaQuery.of(context).size.width * 0.55,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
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

  void onQRDetect(BarcodeCapture capture) {
    final barcode = capture.barcodes.first;
    final String? code = barcode.rawValue;
    if (code != null) {
      handleQRCode(code);
    }
  }


  void handleQRCode(String code) async {
    if (isScanning) return;

    isScanning = true;
    qrCodeResult = code;

    AppLog.i(TAG, "QR Data: $qrCodeResult");

    String? decryptedData = decrypt(qrCodeResult!, AppConstants.clientId);
    AppLog.i(TAG, "Decrypted data: $decryptedData");

    if (decryptedData != null) {
      try {
        controller.stop();

        Map<String, dynamic> jsonMap = jsonDecode(decryptedData);
        setState(() {
          qrPayload = QrPayload.fromJson(jsonMap);
        });
        if (context.mounted) {
          QrScanPojo pojo = QrScanPojo(
            email: qrPayload?.email,
            code: qrPayload?.code,
            mobileNumber: qrPayload?.mobileNumber,
            name: qrPayload?.name,
            isEteller: true,
          );
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QrPaymentView(qrScanPojo: pojo,),
            ),
          );
        }
      } catch (e) {
        AppLog.e(TAG, "JSON parsing error: $e");
        isScanning = false;
        controller.start();
      }
    } else {
      if (context.mounted) {
        controller.stop();
        AppLog.i(TAG, "StoppedHere::");
        context.read<QrPaymentBloc>().add(
          QrPaymentDetailsFetchEvent(qrCodeResult!),
        );
      }
    }
  }

  void _pickImageFromGallery() async {
    try {
      // Pick image and get its file path
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;

      final file = File(pickedFile.path);
      if (!await file.exists()) {
        DialogManager.showErrorDialog(description: "Image file not found");
        return;
      }

      // Initialize scanner
      final controller = mobile_scanner.MobileScannerController(
        formats: [mobile_scanner.BarcodeFormat.qrCode],
      );

      // Analyze using file path
      final capture = await controller.analyzeImage(file.path);
      await controller.dispose();

      // Process results
      if (capture != null && capture.barcodes.isNotEmpty) {
        handleQRCode(capture.barcodes.first.rawValue ?? '');
      } else {
        DialogManager.showErrorDialog(description: "No QR code detected");
      }
    } catch (e) {
      DialogManager.showErrorDialog(description: "Error scanning QR code: ${e.toString()}");
      debugPrint("QR Scan Error: $e");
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
      QPayMerchantDetails qPayMerchantDetails = response.qPayMerchantDetails!;
      if (qPayMerchantDetails.bankTransfer != null && qPayMerchantDetails.bankTransfer!) {
        navigateToPage(context, InterBankTransfer(qPayMerchantDetails: qPayMerchantDetails));
      } else if (qPayMerchantDetails.internalFundTransfer != null && qPayMerchantDetails.internalFundTransfer!) {
        navigateToPage(context, FundTransferView(qPayMerchantDetails: qPayMerchantDetails));
      } else if (qPayMerchantDetails.loadWallet != null && qPayMerchantDetails.loadWallet!) {
        context.read<LoadWalletViewBloc>().add(FetchLoadWalletEvent());
      } else {
        QrScanPojo pojo = QrScanPojo(
          email: qrPayload?.email,
          code: qrCodeResult,
          mobileNumber: response.qPayMerchantDetails?.merchantId,
          name: response.qPayMerchantDetails?.merchantName ?? "",
          isEteller: false,
        );
        navigateToPage(context, QrPaymentView(qrScanPojo: pojo,));
      }
    }
  }
}
