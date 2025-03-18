import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionItem.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/bloc/RecentTransactionBloc.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/bloc/RecentTransactionEvent.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/bloc/RecentTransactionState.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/repository/RecentTransactionRepository.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RecentTransactionView extends StatefulWidget {
  final RecentTransactionPojo recentTransactionPojo;

  final Function(RecentTransactionDetails) recentTransactionItem;

  const RecentTransactionView(
      {Key? key,
      required this.recentTransactionPojo,
      required this.recentTransactionItem})
      : super(key: key);

  @override
  State<RecentTransactionView> createState() => _RecentTransactionViewState();
}

class _RecentTransactionViewState extends State<RecentTransactionView> {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<RecentTransactionRepository>(
      create: (context) => RecentTransactionRepository(),
      child: BlocProvider<RecentTransactionBloc>(
        create: (context) => RecentTransactionBloc(
          recentTransactionRepository:
              context.read<RecentTransactionRepository>(),
        )..add(FetchRecentTransaction(
            recentTransactionPojo: widget.recentTransactionPojo)),
        child: RecentTransaction(context),
      ),
    );
  }

  Widget RecentTransaction(context) {
    return BlocBuilder<RecentTransactionBloc, GlobalApiResponseState>(
        builder: (context, state) {
      if (state.status == GlobalApiStatus.completed) {
        if (state is RecentTransactionApiSuccessState<RecentTransactionApiResponse>) {
          final response = state.data?.details;
          return loadRecentTransactions(context, response);
        }else{
          return Container();
        }
      } else {
        return Container();
      }
    });
  }

  Widget loadRecentTransactions(context, dataList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: padding),
          child: Text(
            AppLocalizations.of(context)!.recentTransactions,
            style: mediumHeadingStyle(Palette.black),
          ),
        ),
        Container(
          height: 500,
          child: ListView.builder(
              itemCount: dataList.length,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    widget.recentTransactionItem(dataList[index]);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: RecentTransactionItem(item: dataList[index]),
                  ),
                );
              }),
        ),
      ],
    );
  }
}
