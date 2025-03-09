import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/LoadFundBankListItem.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListDetails.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/bloc/LoadFundBankListBloc.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/bloc/LoadFundBankListEvent.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/bloc/LoadFundBankListState.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/bloc/Repository/LoadFundBankListRepository.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/bloc/BankListBloc.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';


class LoadFundBankListView extends StatefulWidget {
  final Function(LoadFundBankListDetails) bankDetailsResult;
  final String type;

  const LoadFundBankListView({super.key, required this.bankDetailsResult, required this.type});

  @override
  State<LoadFundBankListView> createState() => _LoadFundBankListViewState();
}

class _LoadFundBankListViewState extends State<LoadFundBankListView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LoadFundBankListRepository>(
          create: (context) => LoadFundBankListRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoadFundBankListBloc>(
            create: (context) => LoadFundBankListBloc(
              loadFundBankListRepository: context.read<LoadFundBankListRepository>(),
            )..add(LoadFundBankListFetch(type: widget.type)),
          ),
        ],
        child: LoadFundBankListPage(
          bankDetailsResult: widget.bankDetailsResult,
        ),
      ),
    );
  }
}

class LoadFundBankListPage extends StatefulWidget {
  final Function(LoadFundBankListDetails) bankDetailsResult;

  const LoadFundBankListPage({super.key, required this.bankDetailsResult});

  @override
  State<LoadFundBankListPage> createState() => _LoadFundBankListPageState();
}

class _LoadFundBankListPageState extends State<LoadFundBankListPage> {
  late AppLocalizations localizations;
  final TextEditingController searchTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(
              titleName: localizations.selectBank,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: halfPadding,
                  right: halfPadding,
                  top: curvedToolbarBottomMargin),
              child: Card(
                color: Palette.white,
                child: bankList(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget bankList() {
    return BlocConsumer<LoadFundBankListBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          const Center(child: CircularProgressIndicator());
        } else if (state.status == GlobalApiStatus.error) {
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!);
          }
        }
      },
      builder: (context, state) {
        if (state.status == GlobalApiStatus.completed) {
          if (state is LoadFundBankListApiSuccessState){
            List<LoadFundBankListDetails> bankList = state.data ?? [];
            return loadBankList(bankList);
          }
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget loadBankList(List<LoadFundBankListDetails> bankList) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        children: [
          searchBankWidget(),
          Expanded(
            child: bankListView(bankList),
          )
        ],
      ),
    );
    // return bankListView(bankList);
  }

  Widget searchBankWidget() {
    return SizedBox(
      height: 40,
      child: TextField(
          controller: searchTextController,
          onChanged: (value) {
            filterBankList(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            prefixIcon: const Icon(Icons.search),
            hintText: localizations.search,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.all(0.0),
          )),
    );
  }

  void filterBankList(String searchQuery) {
    context.read<LoadFundBankListBloc>().add(LoadFundBankListSearch(searchText: searchQuery));
  }

  Widget bankListView(List<LoadFundBankListDetails> bankList) {
    return (bankList.isNotEmpty)
        ? ListView.builder(
      itemCount: bankList.length,
      itemBuilder: (context, index) {
        LoadFundBankListDetails bankDetails = bankList[index];
        return InkWell(
          child: LoadFundBankListItem(bankDetails: bankDetails),
          onTap: () {
            widget.bankDetailsResult(bankDetails);
            Navigator.pop(context);
          },
        );

        LoadFundBankListItem(bankDetails: bankList[index]);
      },
    )
        : const NoDataFoundView();
  }
}
