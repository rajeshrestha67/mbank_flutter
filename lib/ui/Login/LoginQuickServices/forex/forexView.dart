import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/ForexResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/ForexRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import 'bloc/forex_bloc.dart';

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
      body: SafeArea(
        child: Container(
          color: Theme.of(context).colorScheme.primaryContainer.withOpacity(.5),
          child: Column(
            children: [
              AppToolbarView(titleName: 'Forex'),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(halfPadding),
                  child: BlocBuilder<ForexBloc, GlobalApiResponseState>(
                    builder: (context, state) {
                      if (state.status == GlobalApiStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state.status == GlobalApiStatus.completed) {
                        return forexDetails(state.data);
                      } else if (state.status == GlobalApiStatus.error) {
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
      ),
    );
  }

  Widget forexDetails(ForexResponse forexResponse) {
    final textColor = Theme.of(context).textTheme.bodySmall!.color;
    final oddRowColor = Theme.of(context).colorScheme.surface;
    final evenRowColor = Theme.of(context).colorScheme.onBackground;
    return SingleChildScrollView(
      child: DataTable(
        dataRowMaxHeight: 60,
        columnSpacing: 15.0,
        headingRowColor:
            WidgetStateColor.resolveWith((states) => Colors.lightBlueAccent),
        columns: [
          DataColumn(label: Text('Currency', style: TextStyle(color: textColor),)),
          DataColumn(label: Text('Units', style: TextStyle(color: textColor))),
          DataColumn(label: Text('Buying/Rs.', style: TextStyle(color: textColor))),
          DataColumn(label: Text('Selling/Rs.', style: TextStyle(color: textColor))),
        ],
        rows: List.generate(forexResponse.details!.length, (index) {
          Color rowColor = index % 2 == 0 ? evenRowColor : oddRowColor;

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
