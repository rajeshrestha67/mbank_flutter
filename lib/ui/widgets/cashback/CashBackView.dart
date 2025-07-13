import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/CashbackPojo.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackBloc.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/repository/CashbackRepository.dart';

import 'package:mbank_app_flutter/l10n/app_localizations.dart';

import '../../../network/base/GlobalApiResponseState.dart';

class CashBackView extends StatelessWidget {
  final String service, serviceId;
  final double amount;

  const CashBackView(
      {Key? key,
      required this.service,
      required this.serviceId,
      required this.amount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {

    CashbackPojo cashbackPojo = CashbackPojo(
        serviceId: serviceId,
        service: service,
        amount: amount);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CashbackRepository>(
          create: (context) => CashbackRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CashbackBloc>(
            create: (context) => CashbackBloc(
              cashbackRepository: context.read<CashbackRepository>(),
            ),
          ),
        ],
        /*child: CashBackPage(
          cashbackPojo: cashbackPojo,
        ),*/
        child: CashBackPage(cashbackPojo: cashbackPojo),
      ),
    );
  }
}

class CashBackPage extends StatefulWidget {
  final CashbackPojo cashbackPojo;

  const CashBackPage({Key? key, required this.cashbackPojo}) : super(key: key);

  @override
  State<CashBackPage> createState() => _CashBackPageState();
}

class _CashBackPageState extends State<CashBackPage> {
  CashbackApiResponse cashbackApiResponse = CashbackApiResponse();
  late AppLocalizations localizations;
  String TAG = "CashBackPage";

  @override
  void initState() {
    super.initState();
    AppLog.i(TAG, "initStage()");

  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    AppLog.i(TAG, "on build()");

    context
        .read<CashbackBloc>()
        .add(GetCashbackEvent(cashbackPojo: widget.cashbackPojo));

    return BlocListener<CashbackBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          Container();
        } else if (state.status == GlobalApiStatus.completed) {
          setState(() {
            cashbackApiResponse = state.data;
          });
        }
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.transactionAmount,
                      style: regularTextStyle(Palette.textColor, false),
                    ),
                  ),
                  Text(
                    "${localizations.currency} ${widget.cashbackPojo.amount}",
                    style: ltMediumTextStyle(Palette.textColor),
                  )
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.toupCashback,
                      style: regularTextStyle(Palette.textColor, false),
                    ),
                  ),
                  Text(
                    "${localizations.currency} ${cashbackApiResponse.details}",
                    style: ltMediumTextStyle(Palette.textColor),
                  )
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.totalPayingAmount,
                      style: regularTextStyle(Palette.textColor, false),
                    ),
                  ),
                  Text(
                    "${localizations.currency} ${getTotalPayingAmount()}",
                    style: ltMediumTextStyle(Palette.textColor),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  double getTotalPayingAmount() {
    // double totalPayingAmount = double.tryParse(cashbackApiResponse.details)! - double.tryParse(widget.cashbackPojo.amount)!;
    double totalPayingAmount = 0;
    if (cashbackApiResponse.details case var cashback?) {
      totalPayingAmount = widget.cashbackPojo.amount - cashback;
    }
    return totalPayingAmount;
  }
}
