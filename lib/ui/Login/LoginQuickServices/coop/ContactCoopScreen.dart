import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/repository/CoopRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/bloc/CoopContactBloc.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/widgets/ContactCoopView.dart';
import 'bloc/CoopContactEvent.dart';

class CoopContactScreen extends StatelessWidget {
  const CoopContactScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoopRepository>(
          create: (context) => CoopRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<GetCoopContactBloc>(
            create: (context) => CoopContactBloc(
              coopRepository: context.read<CoopRepository>(),
            )..add(CoopContactDetailEvent()),
          ),
        ],
        child: const ContactCoopView(),
      ),
    );
  }
}


