import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchBloc.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/DefaultToolBar.dart';

class SelectBranchView extends StatefulWidget {
  final Function(CoopBranchResponseDetails) bankBranchDetails;

  const SelectBranchView({Key? key, required this.bankBranchDetails}) : super(key: key);

  @override
  State<SelectBranchView> createState() => _SelectBranchViewState();
}

class _SelectBranchViewState extends State<SelectBranchView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoopBranchRepository>(create: (context) => CoopBranchRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CoopBranchBloc>(
            create: (context) => CoopBranchBloc(
              coopBranchRepository: context.read<CoopBranchRepository>(),
            )..add(CoopBranchDetailFetchEvent()),
          ),
        ],
        child: SelectBankBranchPage(onBranchSeleted: widget.bankBranchDetails),
      ),
    );
  }
}

class SelectBankBranchPage extends StatefulWidget {
  final Function(CoopBranchResponseDetails) onBranchSeleted;

  const SelectBankBranchPage({Key? key, required this.onBranchSeleted}) : super(key: key);

  @override
  State<SelectBankBranchPage> createState() => _SelectBankBranchPageState();
}

class _SelectBankBranchPageState extends State<SelectBankBranchPage> {
  String selectedBranch = '';
  List<CoopBranchResponseDetails> bankBranchResponseDetails = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          const DefaultToolBar(
            titleName: "Select Branch",
          ),
          const SizedBox(
            height: 10,
          ),
          searchView(context),
          const SizedBox(
            height: 10,
          ),
          BlocBuilder<CoopBranchBloc, GlobalApiResponseState>(
            builder: (context, state) {
              if (state.status case GlobalApiStatus.loading) {
                return const CircularProgressIndicator();
              } else if (state.status case GlobalApiStatus.completed) {
                return mainView(state.data);
              } else if (state.status case GlobalApiStatus.error) {
                ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                return Container();
              } else {
                return Container();
              }
            },
          ),
        ],
      )),
    );
  }

  Widget searchView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Palette.primaryColor),
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: Theme.of(context).colorScheme.secondary,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle: TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        color: Palette.black,
                        fontFamily: "OpenSans",
                        fontWeight: FontWeight.w400,
                      ),
                      hintText: AppLocalizations.of(context)!.search),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget mainView(CoopBranchResponse data) {
    bankBranchResponseDetails = data.details!;
    return Expanded(
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: bankBranchResponseDetails.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedBranch = bankBranchResponseDetails[index].name ?? "";
                  widget.onBranchSeleted(bankBranchResponseDetails[index]);
                  Navigator.of(context).pop();
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: halfMargin, horizontal: padding),
                child: Text(
                  bankBranchResponseDetails[index].name ?? "",
                  style: const TextStyle(fontSize: regularTextSize),
                ),
              ),
            );
          }),
    );
  }
}
