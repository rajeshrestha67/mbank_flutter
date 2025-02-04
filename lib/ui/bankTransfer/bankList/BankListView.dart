import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/bloc/BankListBloc.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/repository/BankListRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class BankListView extends StatelessWidget {
  final bool isCoop;

  const BankListView({Key? key, required this.isCoop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BankListRepository>(
          create: (context) => BankListRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<BankListBloc>(
            create: (context) => BankListBloc(
              bankListRepository: context.read<BankListRepository>(),
            )..add(BankListFetch(isCoop: false)),
          ),
        ],
        child: const BankList(),
      ),
    );
  }
}

class BankList extends StatelessWidget {
  const BankList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.primaryColor,
      body: SafeArea(
        child: BlocListener<BankListBloc, ApiResponseState>(
          listener: (context, state) {
            if (state.status == Status.loading) {
              Container();
            } else if (state.status == Status.completed) {}
          },
          child: Stack(
            children: [
              CurvedToolBar(
                titleName: "Select Bank",
              )
            ],
          ),
        ),
      ),
    );
  }
}
