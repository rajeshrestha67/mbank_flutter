import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/repository/CoopRepository.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactBloc.dart';

import '../../network/base/ApiResponseState.dart';
import '../custom/appToolbar/AppToolbar.dart';
import 'bloc/CoopContactEvent.dart';

class CoopContactScreen extends StatelessWidget {
  const CoopContactScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoopRepository>(
          create: (context) => CoopRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CoopContactBloc>(
            create: (context) => CoopContactBloc(
              coopRepository: context.read<CoopRepository>(),
            )..add(CoopContactDetailEvent()),
          )
        ],
        child: const ContactCoopView(),
      ),
    );
  }
}

class ContactCoopView extends StatelessWidget {
  const ContactCoopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppToolbarView(titleName: 'Contact Chandragiri'),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                top: 16.0,
                right: 16.0,
                bottom: 65.0,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: BlocBuilder<CoopContactBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return const Center(
                        child: Text("Hello World"),
                      );
                    } else if (state.status == Status.error) {
                      return const Center(
                        child: Text("Something Went Wrong"),
                      );
                    }

                    return Container(); // Fallback if no condition matches
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
