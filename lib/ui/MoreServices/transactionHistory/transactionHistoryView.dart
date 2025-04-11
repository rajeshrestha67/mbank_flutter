import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/network/repository/TransactionHistoryRepository.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryBloc.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/widgets/CustomFormField.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/buildRowDetail.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../support/utils/SharedPreferenceManager.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TransactionHistoryView extends StatelessWidget {
  const TransactionHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TransactionHistoryRepository>(
          create: (context) => TransactionHistoryRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TransactionHistoryBloc>(
            create: (context) => TransactionHistoryBloc(
              transactionHistoryRepository:
                  context.read<TransactionHistoryRepository>(),
            ),
          ),
        ],
        child: TransactionHistoryViewPage(
          key: GlobalKey(),
        ),
      ),
    );
  }
}

class TransactionHistoryViewPage extends StatefulWidget {
  const TransactionHistoryViewPage({super.key});

  @override
  State<TransactionHistoryViewPage> createState() =>
      _TransactionHistoryViewPageState();
}

class _TransactionHistoryViewPageState
    extends State<TransactionHistoryViewPage> {
  int pageNumber = 0;
  List<TransactionHistoryResponseTransactionList> transactionHistory = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _isloaded = false;
  bool _transactionHistoryHasMore = true;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  FocusNode fromDateFocusNode = FocusNode();
  FocusNode toDataFocusNode = FocusNode();

  final Map<int, bool> _expandedStates = {};

  late AppLocalizations localization;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {

    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent &&
        _transactionHistoryHasMore && !_isLoading) {
      setState(() {
        _isLoading = true;
        pageNumber++;
      });

      _fetchTransactionHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              AppToolbarView(titleName: localization.transactionHistory),
              inputForm(),
              Expanded(child: _buildTransactionHistory()),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectFromDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        fromDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _selectToDate() async {
    DateTime? initialDate = DateTime.now();
    DateTime? firstDate = DateTime.now();


    if (fromDateController.text.isNotEmpty) {
      DateTime? startDate =
      DateFormat('yyyy-MM-dd').parse(fromDateController.text);
      initialDate = startDate;
      firstDate = startDate;
    }

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        toDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Widget inputForm() {
    localization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              blurRadius: 4,
              color: Theme.of(context).shadowColor,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomFormField(
                    controller: fromDateController,
                    labelText: 'From Date',
                    prefixIcon: Icons.date_range_rounded,
                    focusNode: fromDateFocusNode,
                    readOnly: true,
                    onTap: _selectFromDate,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: CustomFormField(
                    controller: toDateController,
                    labelText: 'To Date',
                    prefixIcon: Icons.date_range_rounded,
                    focusNode: toDataFocusNode,
                    onTap: _selectToDate,
                    readOnly: true,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 200),
            GestureDetector(
              onTap: () async {
                // Reset page number, history, and set loading to true
                setState(() {
                  pageNumber = 0;
                  transactionHistory.clear();
                  _isLoading = true;
                  _isloaded = true;
                });


                _fetchTransactionHistory();
              },
              child: CustomButton(
                titleName: localization.submit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _fetchTransactionHistory() async {
    String? mPin = await SharedPreferenceManager.getMpin();
    context.read<TransactionHistoryBloc>().add(
      FetchTransactionHistoryDetailEvent(
        page_no: pageNumber,
        from_date: fromDateController.text,
        to_date: toDateController.text,
        mPin: mPin,
      ),
    );
  }

  Widget _buildTransactionHistory() {
    localization = AppLocalizations.of(context)!;
    return BlocListener<TransactionHistoryBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
          LoadingDialog.show(context, key: ObjectKey(localization.loadingTransactionHistory));
        } else if (state.status == Status.completed) {
          final transactionHistoryResponse = state.data as TransactionHistoryResponse;


          setState(() {
            transactionHistory.addAll(transactionHistoryResponse.details!.transactionList!);
            _transactionHistoryHasMore = transactionHistoryResponse.details!.lastPage! > pageNumber;
            _isLoading = false;
          });
          LoadingDialog.hide(context);
        }
      },
      child: showTransactionHistory(),
    );
  }

  Widget showTransactionHistory() {
    localization = AppLocalizations.of(context)!;
    if (_isloaded && transactionHistory.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(padding),
        child: Center(
            child: Text(localization.noTransactionHistory)),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount:
      transactionHistory.length,
      itemBuilder: (context, index) {
        if (index == transactionHistory.length) {

          return const Padding(
            padding: EdgeInsets.all(padding),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        var isExpanded = _expandedStates[index] ?? false;
        final transactionList = transactionHistory[index];
        return GestureDetector(
          onTap: () => setState(
                () {
              _expandedStates[index] = !isExpanded;
            },
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.all(halfPadding),
            padding: const EdgeInsets.all(padding),
            decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: [
                  BoxShadow(
                    spreadRadius: 0,
                    color: Theme.of(context).shadowColor,
                    blurRadius: 3,
                  )
                ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BuildRowDetail(
                  iconUrl: transactionList.iconUrl,
                  label1: localization.transactionIdentifier,
                  value1: transactionList.transactionIdentifier!,
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: isExpanded
                      ? expandedView(transactionList)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget expandedView(
      TransactionHistoryResponseTransactionList transactionList) {
    localization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BuildRowDetail(
            label1: localization.service,
            value1: transactionList.service!,
            label2: "${localization.service} to",
            value2: transactionList.serviceTo.toString(),
          ),
          BuildRowDetail(
            label1: localization.status,
            value1: transactionList.status!,
            label2: localization.amount,
            value2: transactionList.amount.toString(),
          ),
        ],
      ),
    );
  }
}
