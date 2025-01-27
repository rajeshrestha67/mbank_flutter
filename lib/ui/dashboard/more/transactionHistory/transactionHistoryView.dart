import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/network/repository/TransactionHistoryRepository.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomProceedButton.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/transactionHistory/bloc/transactionHistoryBloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/widgets/CustomFormField.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/custom_text_field.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../support/utils/ToastUtils.dart';
import '../../../../support/utils/extensions/AppLog.dart';
import '../../../custom/appToolbar/AppToolbar.dart';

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
  bool _transactionHistoryHasMore = true;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  FocusNode fromDateFocusNode = FocusNode();
  FocusNode toDataFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent &&
        _transactionHistoryHasMore &&
        !_isLoading) {
      // _fetchTransactionHistoryDetails(pageNumber);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              AppToolbarView(titleName: 'Transaction History'),
              inputForm(),
              _buildTransactionHistory(),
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
    DateTime? firstDate = DateTime(1950);

    // Check if the start date is set, and use it as the initialDate and firstDate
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
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        toDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Widget inputForm() {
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
                  ),
                ),
              ],
            ),
            const SizedBox(width: 200),
            GestureDetector(
              onTap: _selectFromDate,
              child: const CustomProceedButton(
                titleName: "Submit",

              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionHistory(){
    return BlocBuilder<TransactionHistoryBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.status == Status.completed) {
          final transactionHistoryResponse = state.data as TransactionHistoryResponse;
          setState(() {
            transactionHistory.addAll(transactionHistoryResponse.details!.transactionList!);
            _transactionHistoryHasMore =
                transactionHistoryResponse.details!.lastPage! > pageNumber + 1;
            if (_transactionHistoryHasMore) pageNumber++;
          });
          return showTransactionHistory();
        } else if (state.status == Status.error) {
          return Text("Oops! ${state.message}");
        }
        return Container();
      },
    );
  }

  Widget showTransactionHistory(){
    return Container();
  }
}

