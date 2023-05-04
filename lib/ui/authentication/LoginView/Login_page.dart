import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bankBannerBloc/BankBannerBloc.dart';
import 'bloc/bankBannerBloc/BankBannerState.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BankBannerBloc, BankBannerState>(
      builder: (context, state) {
        if (state is BankBannerLoadingState) {
          return const CircularProgressIndicator();
        }
        if (state is BankBannerFetchedState) {
          return const Text('data feteched 1');
        }
        return const Text("some flag");
      },
    );
  }
}
