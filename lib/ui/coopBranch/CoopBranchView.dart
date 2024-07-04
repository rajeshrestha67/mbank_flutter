import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/ui/coopBranch/bloc/coopBranchBloc.dart';

class CoopBranchView extends StatefulWidget {
  const CoopBranchView({super.key});

  @override
  State<CoopBranchView> createState() => _CoopBranchViewState();
}

class _CoopBranchViewState extends State<CoopBranchView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoopBranchRepository>(
          create: (context) => CoopBranchRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CoopBranchBloc>(
            create: (context) => CoopBranchBloc(
              coopBranchRepository: context.read<CoopBranchRepository>(),
            )..add(CoopBranchDetailFetchEvent()),
          ),
        ],
        child: const CoopBranchViewPage(),
      ),
    );
  }
}

class CoopBranchViewPage extends StatefulWidget {
  const CoopBranchViewPage({super.key});

  @override
  State<CoopBranchViewPage> createState() => _CoopBranchViewPageState();
}

class _CoopBranchViewPageState extends State<CoopBranchViewPage> {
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