import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/BankListItem.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

import 'repository/BankListRepository.dart';

class BankListView extends StatefulWidget {
  final Function(BankDetails) bankDetailsResult;

  const BankListView({super.key, required this.bankDetailsResult});

  @override
  State<BankListView> createState() => _BankListViewState();
}

class _BankListViewState extends State<BankListView> {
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
        child: BankListPage(
          bankDetailsResult: widget.bankDetailsResult,
        ),
      ),
    );
  }
}

class BankListPage extends StatefulWidget {
  final Function(BankDetails) bankDetailsResult;

  const BankListPage({super.key, required this.bankDetailsResult});

  @override
  State<BankListPage> createState() => _BankListPageState();
}

class _BankListPageState extends State<BankListPage> {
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
    return BlocConsumer<BankListBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
          const Center(child: CircularProgressIndicator());
        } else if (state.status == Status.error) {
          ErrorHandler.handleError(state.exception);
        }
      },
      builder: (context, state) {
        if (state.status == Status.completed) {
          List<BankDetails> bankList = state.data ?? [];
          return loadBankList(bankList);
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget loadBankList(List<BankDetails> bankList) {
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
    context.read<BankListBloc>().add(BankListSearch(searchText: searchQuery));
  }

  Widget bankListView(List<BankDetails> bankList) {
    return (bankList.isNotEmpty)
        ? ListView.builder(
            itemCount: bankList.length,
            itemBuilder: (context, index) {
              BankDetails bankDetails = bankList[index];
              return InkWell(
                child: BankListItem(bankDetails: bankDetails),
                onTap: () {
                  widget.bankDetailsResult(bankDetails);
                  Navigator.pop(context);
                },
              );

              BankListItem(bankDetails: bankList[index]);
            },
          )
        : const NoDataFoundView();
  }
}
