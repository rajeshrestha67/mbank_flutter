import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/ChooseNLoadOptionView/ChooseNLoadOptionView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/LoadWalletView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeState.dart';
import 'package:mbank_app_flutter/ui/widgets/immediateService/ImmediateServiceScreen.dart';

import '../../../../configs/Dimens.dart';
import '../../../../network/apiResponse/BankingServiceResponse.dart';
import '../../../../support/constants/BankingServiceConstants.dart';
import '../../../BankingServices/bankTransfer/BankTransferView.dart';
import '../../../BankingServices/bankTransfer/fundTransfer/FundTransferView.dart';
import '../bloc/HomeBloc.dart';
import 'BankingServiceItemView.dart';

class BankingServiceView extends StatefulWidget {
  final Function(List<BankingServiceDetails> activeServices) onServiceLoaded;

  const BankingServiceView({super.key, required this.onServiceLoaded});

  @override
  State<BankingServiceView> createState() => _BankingServiceViewState();
}

class _BankingServiceViewState extends State<BankingServiceView> {
  bool _dataSent = false;
  List<BankingServiceDetails> bankingServiceList = [];

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(FetchBankingService());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.completed) {
          if (state is BankingServiceSuccessState) {
            if (!_dataSent && state.data is List<BankingServiceDetails>) {
              _dataSent = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                widget.onServiceLoaded.call(state.data);
              });
            }
            setState(() {
              if (state.data != null) {
                var data = state.data as List<BankingServiceDetails>;
                bankingServiceList = data
                    .where((bankingServices) => bankingServices.status == "Active")
                    .where((bankingServices) => bankingServices.type == "dashboard")
                    .where((bankingServices) => bankingServices.uniqueIdentifier != "remittance")
                    .toList();
                bankingServiceList.sort((a,b) => (a.appOrder ?? 0).compareTo((b.appOrder ?? 0)));
              }
            });
          }
        }
      },
      child: loadBankingService(),
    );
  }

  Widget loadBankingService() {
    return Padding(
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: const BorderRadius.all(Radius.circular(15)),
              boxShadow: [
                BoxShadow(
                  color: context.shadowColor,
                  spreadRadius: 0,
                  blurRadius: 8,
                  //blurStyle: BlurStyle.inner,
                ),
              ],
            ),
            height: 80,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Center(
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  // itemCount: activeService.length,
                  itemCount: bankingServiceList.length,
                  itemBuilder: (BuildContext context, int index) => GestureDetector(
                    child: BankingServiceItemView(bankingServiceDetail: bankingServiceList[index]),
                    onTap: () {
                      handleBankServiceNavigation(bankingServiceList[index]);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void handleBankServiceNavigation(BankingServiceDetails bankingService) {
    BankingServiceConstants bankingServiceConstants = BankingServiceConstants.values.byName(bankingService.uniqueIdentifier!);

    debugPrint(" constants name:: ${bankingServiceConstants.name}");
    debugPrint("service constants: $bankingServiceConstants");
    Widget view;

    switch (bankingServiceConstants) {
      case BankingServiceConstants.cardless_transfer:
        //startActivity(new Intent(getContext(), OTPRequestActivity.class));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.bank_transfer:
        //startActivity(new Intent(getContext(), SendMoneyActivity.class));
        view = const BankTransferView();
        break;
      case BankingServiceConstants.load_fund:
        //startActivity(new Intent(getContext(), LoadFundActivity.class));
        view = const ChooseNLoadOptionView();
        break;
      case BankingServiceConstants.load_wallet:
        //startActivity(new Intent(getContext(), LoadWalletActivity.class));
        view = const LoadwalletView();
        break;

      case BankingServiceConstants.credit_card:
        // startActivity(new Intent(getContext(), CreditCardActivity.class));
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.qr_payment:
        /* Log.d("PERMISSION_MANAGER", String.valueOf(ActivityCompat.checkSelfPermission(getContext(), Manifest.permission.CAMERA)));
        checkPermission();
        if (permissionGranted) {
          Intent intent = new Intent(getContext(), QRSupportingActivity.class);
          startActivity(intent);
        } else {
          requestCameraPermission();
        }*/
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.remittance:
        /*Intent intent = new Intent(getContext(), RemittanceActivity.class);
        startActivity(intent);*/
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.fund_transfer_dashboard:
        view = const FundTransferView();
        break;

      case BankingServiceConstants.change_mpin:
        // startActivity(new Intent(getContext(), ChangePinnActivity.cla
        // ss));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.downloaded_pdf:
        // startActivity(new Intent(getContext(), DownloadActivity.class));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.suggestion_box:
        // startActivity(new Intent(getContext(), SuggestionboxActivity.class).putExtra("name", "Suggestion Box"));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.coop_transfer:
        /* startActivity(new Intent(getActivity(), ConnectIPSActivity.class)
            .putExtra("isCoop", "true")
            .setFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));*/
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.express_bank_transfer:
        view =  ExpressBankTransferView(titleName: bankingService.name ?? "" ,);
      default:
        /*ComingSoonDialogue comingSoonDialogue = new ComingSoonDialogue();
        comingSoonDialogue.show(getChildFragmentManager(), "");*/
        view = const ImmediateServiceScreen();
        break;
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return view;
    }));
  }
}
