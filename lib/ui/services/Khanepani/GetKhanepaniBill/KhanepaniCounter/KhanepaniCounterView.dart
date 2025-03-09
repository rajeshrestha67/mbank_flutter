import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/KhanepaniCounterListItem.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/KhanepaniCounterBloc.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/KhanepaniCounterEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/KhanepaniCounterState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/bloc/Repository/KhanepaniCounterRespository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class KhanepaniCounterListView extends StatefulWidget {
  final Function(KhanepaniGetCounterResponseDetails) counterDetailsResult;
  const KhanepaniCounterListView({super.key, required this.counterDetailsResult});

  @override
  State<KhanepaniCounterListView> createState() => _KhanepaniCounterListViewState();
}

class _KhanepaniCounterListViewState extends State<KhanepaniCounterListView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<KhanepaniCounterRepository>(
          create: (context) => KhanepaniCounterRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<KhanepaniCounterListBloc>(
            create: (context) => KhanepaniCounterListBloc(
              khanepaniCounterRepository: context.read<KhanepaniCounterRepository>(),
            )..add(KhanepaniCounterListFetch()),
          ),
        ],
        child: KhanepaniCounterView(counterDetailsResult: widget.counterDetailsResult),
      ),
    );
  }
}
class KhanepaniCounterView extends StatefulWidget {
  final Function(KhanepaniGetCounterResponseDetails) counterDetailsResult;
  const KhanepaniCounterView({super.key, required this.counterDetailsResult});

  @override
  State<KhanepaniCounterView> createState() => _KhanepaniCounterViewState();
}

class _KhanepaniCounterViewState extends State<KhanepaniCounterView> {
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
              titleName: localizations.selectCounter,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: halfPadding,
                  right: halfPadding,
                  top: curvedToolbarBottomMargin),
              child: Card(
                color: Palette.white,
                child: counterList(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget counterList() {
    return BlocConsumer<KhanepaniCounterListBloc, GlobalApiResponseState>(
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
          if (state is KhanepaniCounterListApiSuccessState) {
            List<KhanepaniGetCounterResponseDetails> counterList = state.data ?? [];
            return loadKhanepaniCounterList(counterList);
          }
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget loadKhanepaniCounterList(List<KhanepaniGetCounterResponseDetails> counterList) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        children: [
          searchWidget(),
          Expanded(
            child: counterListView(counterList),
          )
        ],
      ),
    );
    // return bankListView(bankList);
  }

  Widget searchWidget() {
    return SizedBox(
      height: 40,
      child: TextField(
          controller: searchTextController,
          onChanged: (value) {
            filterCounterList(value);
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
  void filterCounterList(String searchQuery) {
    context.read<KhanepaniCounterListBloc>().add(KhanepaniCounterListSearch(searchText: searchQuery));
  }

  Widget counterListView(List<KhanepaniGetCounterResponseDetails> counterList) {
    return (counterList.isNotEmpty)
        ? ListView.builder(
      itemCount: counterList.length,
      itemBuilder: (context, index) {
        KhanepaniGetCounterResponseDetails counterDetails = counterList[index];
        return InkWell(
          child: KhanepaniCounterListItem(counterDetails: counterDetails),
          onTap: () {
            widget.counterDetailsResult(counterDetails);
            Navigator.pop(context);
          },
        );
      },
    )
        : const NoDataFoundView();
  }
}