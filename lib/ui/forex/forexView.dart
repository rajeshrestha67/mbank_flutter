import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/ForexResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/ForexResponseDetails.dart';
import 'package:mbank_app_flutter/network/repository/ForexRepository.dart';
import 'package:mbank_app_flutter/ui/forex/bloc/forex_bloc.dart';

import '../../configs/Palette.dart';
import '../../network/base/ApiResponseState.dart';
import '../custom/appToolbar/AppToolbar.dart';

class ForexView extends StatefulWidget {
  const ForexView({super.key});

  @override
  State<ForexView> createState() => _ForexViewState();
}

class _ForexViewState extends State<ForexView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ForexRepository>(
          create: (context) => ForexRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ForexBloc>(
            create: (context) => ForexBloc(
              forexRepository: context.read<ForexRepository>(),
            )..add(ForexDetailFetchEvent()),
          ),
        ],
        child: const ForexViewPage(),
      ),
    );
  }
}

class ForexViewPage extends StatefulWidget {
  const ForexViewPage({super.key});

  @override
  State<ForexViewPage> createState() => _ForexViewPageState();
}

class _ForexViewPageState extends State<ForexViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'Forex'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: BlocBuilder<ForexBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return forexDetails(state.data);
                    } else if (state.status == Status.error) {
                      return Text("Oops! ${state.message}");
                    }
                    return Container(); // Fallback if no condition matches
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget forexDetails(ForexResponse forexResponse) {
    return SingleChildScrollView(
      child: DataTable(
        dataRowMaxHeight: 60,
        columnSpacing: 15.0,
        headingRowColor:
            WidgetStateColor.resolveWith((states) => Colors.lightBlueAccent),
        columns: const [
          DataColumn(label: Text('Currency')),
          DataColumn(label: Text('Units')),
          DataColumn(label: Text('Buying/Rs.')),
          DataColumn(label: Text('Selling/Rs.')),
        ],
        rows: List.generate(forexResponse.details!.length, (index) {
          Color rowColor = index % 2 == 0 ? Colors.white : Colors.grey[200]!;

          return DataRow(
            color: WidgetStateColor.resolveWith((states) => rowColor),
            cells: [
              DataCell(
                  Text(forexResponse.details![index].baseCurrency.toString())),
              DataCell(
                  Text(forexResponse.details![index].baseValue.toString())),
              DataCell(
                  Text(forexResponse.details![index].targetBuy.toString())),
              DataCell(
                  Text(forexResponse.details![index].targetSell.toString())),
            ],
          );
        }),
      ),
    );
  }
}
