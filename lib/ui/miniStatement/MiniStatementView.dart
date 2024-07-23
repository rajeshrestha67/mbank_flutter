import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/MiniStatementResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';

import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/MiniStatementRepository.dart';
import '../custom/appToolbar/AppToolbar.dart';
import 'bloc/miniStatement_bloc.dart';

class MiniStatementView extends StatelessWidget {
  final String selectedAccountNumber;

  const MiniStatementView({super.key, required this.selectedAccountNumber});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MiniStatementRepository>(
            create: (context) => MiniStatementRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<MiniStatementBloc>(
            create: (context) => MiniStatementBloc(
              miniStatementRepository: context.read<MiniStatementRepository>(),
            )..add(FetchMiniStatement(
                selectedAccountNumber: selectedAccountNumber)),
          ),
        ],
        child: MiniStatementViewPage(
          selectedAccountNumber: selectedAccountNumber,
        ),
      ),
    );
  }
}

class MiniStatementViewPage extends StatefulWidget {
  final String selectedAccountNumber;

  const MiniStatementViewPage({super.key, required this.selectedAccountNumber});

  @override
  State<MiniStatementViewPage> createState() => _MiniStatementViewPageState();
}

class _MiniStatementViewPageState extends State<MiniStatementViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'Mini Statement'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: BlocBuilder<MiniStatementBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return miniStatement(state.data);
                    } else if (state.status == Status.error) {
                      return Text("Something Went Wrong! ${state.message}");
                    }
                    return Container();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget miniStatement(MiniStatementResponse miniStatementResponse) {
    final textColor = Palette.white;
    final oddRowColor = Theme.of(context).colorScheme.surface;
    final evenRowColor = Theme.of(context).colorScheme.onBackground;
    return Column(
      children: [
        Text("Statement Details for ${widget.selectedAccountNumber}"),
        const SizedBox(height: 16,),
        SingleChildScrollView(
          child: DataTable(
            dataRowMaxHeight: 60,
            columnSpacing: 55.0,
            headingRowColor:
                WidgetStateColor.resolveWith((states) => Colors.lightGreen.shade300),
            columns: [
              DataColumn(
                  label: Text(
                'Date',
                style: TextStyle(color: textColor),
              )),
              DataColumn(
                  label: Text('Remarks', style: TextStyle(color: textColor))),
              DataColumn(
                  label: Text('Amount /Rs.', style: TextStyle(color: textColor))),
            ],
            rows: List.generate(
                miniStatementResponse.details!.ministatementList!.length, (index) {
              Color rowColor = index % 2 == 0 ? evenRowColor : oddRowColor;

              return DataRow(
                color: WidgetStateColor.resolveWith((states) => rowColor),
                cells: [
                  DataCell(Text(miniStatementResponse
                      .details!.ministatementList![index].transactionDate
                      .toString())),
                  DataCell(Text(miniStatementResponse
                      .details!.ministatementList![index].remarks
                      .toString())),
                  DataCell(Text(miniStatementResponse
                      .details!.ministatementList![index].amount
                      .toString())),
                ],
              );
            }),
          ),
        ),
        const SizedBox(height: 16,),
        Text("Available Balance ${miniStatementResponse.details!.availableBalance} as of ${miniStatementResponse.details!.balanceDate}" ),
      ],
    );
  }
}
