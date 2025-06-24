import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferBankList/ExpressBankTransferBankListItemView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/repository/ExpressBankTransferRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class ExpressBankTransferBankListView extends StatefulWidget {
  final Function(ExpressBankTrasnsferBankListDetails) bankListDidClicked;
  final bool isMobileReceiver;
  const ExpressBankTransferBankListView({super.key, required this.bankListDidClicked, required this.isMobileReceiver});

  @override
  State<ExpressBankTransferBankListView> createState() => _ExpressBankTransferBankListViewState();
}

class _ExpressBankTransferBankListViewState extends State<ExpressBankTransferBankListView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
            child: MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => ExpressBankTransferRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ExpressBankTransferBloc>(
              create: (context) =>
                  ExpressBankTransferBloc(expressBankTransferRepository: context.read<ExpressBankTransferRepository>())),
        ],
        child: ExpressBankTransferBankListViews(bankListDidClicked: widget.bankListDidClicked, isMobileReceiver: widget.isMobileReceiver,),
      ),
    )));
  }
}
class ExpressBankTransferBankListViews extends StatefulWidget {
  final Function(ExpressBankTrasnsferBankListDetails) bankListDidClicked;
  final bool isMobileReceiver;
  const ExpressBankTransferBankListViews({super.key, required this.bankListDidClicked,  required this.isMobileReceiver});

  @override
  State<ExpressBankTransferBankListViews> createState() => _ExpressBankTransferBankListViewsState();
}

class _ExpressBankTransferBankListViewsState extends State<ExpressBankTransferBankListViews> {
  final TextEditingController searchTextController = TextEditingController();
  List<ExpressBankTrasnsferBankListDetails> bankList = [];
  List<ExpressBankTrasnsferBankListDetails> searchBankList = [];

  @override
  void initState() {
    super.initState();
    context.read<ExpressBankTransferBloc>().add(ExpressBankTransferBankListFetch());
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Bank List"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              child: bankListView(),
            ),
          ),
        )
      ],
    );
  }
  Widget bankListView() {
    return MultiBlocListener(
      listeners: [
        BlocListener<ExpressBankTransferBloc, GlobalApiResponseState>(
          listener: (context, state) {
            switch (state.status) {
              case GlobalApiStatus.loading:
                LoadingDialog.show(context, key: const ObjectKey("Loading user data.."));
                break;
              case GlobalApiStatus.completed:
                LoadingDialog.hide(context);
                if (state is ExpressBankTransferBankListApiSuccessState) {
                  final resp = state.data as ExpressBankTrasnsferBankListResponse;
                  final response = resp.details ?? [];
                  setState(() {
                    if (widget.isMobileReceiver){
                      bankList = response.where((e) => ((e.isMobileEnabled?.toUpperCase() ?? "") == "Y")).toList();
                    }else{
                      bankList = response;
                    }
                    searchBankList = bankList;
                  });
                }
                break;
              case GlobalApiStatus.error:
                LoadingDialog.hide(context);
                Toastutils.showToast((state.exception != null) ? state.exception!.message : "Error");
                // ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                break;

              default:
                LoadingDialog.hide(context);
            }
          },
        ),
      ],
      child: loadBankList(),
    );
  }
  Widget loadBankList() {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        children: [
          searchWidget(),
          Expanded(child: listView())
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
            filterBankList(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            prefixIcon: const Icon(Icons.search),
            hintText: context.localizations.search,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.all(0.0),
          )),
    );
  }
  Widget listView() {
    return (searchBankList.isNotEmpty)
        ? ListView.builder(
          itemCount: searchBankList.length,
          itemBuilder: (context, index) {
            return InkWell(
              child: ExpressBankTransferBankListItemView(banksListDetails: searchBankList[index],),
              onTap: () {
                widget.bankListDidClicked(searchBankList[index]);
                Navigator.pop(context);
              },
            );
          },
        )
        : const NoDataFoundView();
  }
  void filterBankList(String query) {
    setState(() {
      if (query.isEmpty) {
        searchBankList = bankList;
      } else {
        searchBankList = bankList.where((e) => (e.institutionName ?? "").toLowerCase().contains(query.toLowerCase())).toList();
      }
    });
  }
}
