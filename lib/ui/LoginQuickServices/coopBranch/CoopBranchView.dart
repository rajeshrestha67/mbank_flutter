import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/coopBranch/bloc/coopBranchBloc.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/coopBranch/bloc/coopBranchState.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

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
        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(.5),
        child: Column(
          children: [
            AppToolbarView(titleName: 'Branch'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: BlocBuilder<CoopBranchBloc, GlobalApiResponseState>(
                  builder: (context, state) {
                    if (state.status case GlobalApiStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status case GlobalApiStatus.completed) {
                      if (state is CoopBranchFetchSuccessState) {
                        return coopBranchDetails(state.data);
                      }
                      return Container();
                    } else if (state.status case GlobalApiStatus.error) {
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

  Widget coopBranchDetails(CoopBranchResponse coopBranchResponse) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final backgroundColor = Theme.of(context).colorScheme.background;
    final subBackgroundColor = Theme.of(context).colorScheme.onBackground;
    final shadowColor = Theme.of(context).shadowColor;

    return ListView.builder(
      itemCount: coopBranchResponse.details!.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(left: halfMargin, right: halfMargin, bottom: halfMargin),
          padding: const EdgeInsets.all(padding),
          decoration: BoxDecoration(
              color: subBackgroundColor,
              borderRadius: BorderRadius.circular(20.0),
              boxShadow: [BoxShadow(blurRadius: 3, spreadRadius: 2, color: shadowColor)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                coopBranchResponse.details![index].name.toString(),
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              const SizedBox(
                height: 4,
              ),
              Text("Address: ${coopBranchResponse.details![index].address.toString()}"),
              const SizedBox(
                height: 4,
              ),
              Text("Email: ${coopBranchResponse.details![index].email.toString()}"),
              const SizedBox(
                height: 4,
              ),
              Text("Telephone Number:  ${coopBranchResponse.details![index].telephoneNumber.toString()}"),
              const SizedBox(
                height: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 80,
                    child: ElevatedButton(
                      onPressed: () {
                        // Action to perform when button is pressed
                        context.makePhoneCall(coopBranchResponse.details?[index].telephoneNumber.toString() ?? "");
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Palette.white, backgroundColor: primaryColor, // Text color
                      ),
                      child: const Text('Call'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
