import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanStatementItemRow.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/widget/SelectLoanAccountWidget.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/widget/customFilterButton.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

const String tag = "Loan Statement View";

class LoanStatementView extends StatelessWidget {
  const LoanStatementView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider<LoanRepository>(create: (context) => LoanRepository())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoanBloc>(
            create: (context) => LoanBloc(loanRepository: context.read<LoanRepository>()),
          ),
        ],
        child: const LoanStatementViewPage(),
      ),
    );
  }
}

class LoanStatementViewPage extends StatefulWidget {
  const LoanStatementViewPage({super.key});

  @override
  State<LoanStatementViewPage> createState() => _LoanStatementViewPageState();
}

class _LoanStatementViewPageState extends State<LoanStatementViewPage> {
  AccountDetail? selectedAccount;
  LoanStatementResponse? loanStatementResponse;

  bool selectedAccountError = false;

  String selectedDuration = "7 Days";

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DateTime? toDate;
  DateTime? fromDate;

  @override
  void initState() {
    super.initState();
    toDate = DateTime.now();
    fromDate = toDate?.subtract(const Duration(days: 7));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoanBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status case GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status case GlobalApiStatus.completed) {
          LoadingDialog.hide(context);

          if (state is FetchLoanStatementSuccessState) {
            setState(() {
              loanStatementResponse = state.data;
            });
          }
        } else if (state.status case GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
        } else {
          LoadingDialog.hide(context);
        }
      },
      child: mainView(),
    );
  }

  Widget mainView() {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Loan Statement"),
            Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
              child: Card(
                color: context.surfaceColor,
                child: Column(
                  children: [
                    selectAccount(),
                    filter(),
                    const SizedBox(height: margin),
                    loanStatement(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget selectAccount() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: SelectLoanAccountWidget(
        onAccountSelected: (AccountDetail accountDetails) {
          AppLog.i(tag, "on account selected: ${accountDetails.mainCode}");
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {
              selectedAccount = accountDetails;
              selectedAccountError = false;
              _fetchStatement();
            });
          });
        },
      ),
    );
  }

  Widget filter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CustomFilterButton(
          title: "7 Days",
          isSelected: selectedDuration == "7 Days",
          onTap: () {
            toDate = DateTime.now();
            fromDate = toDate?.subtract(const Duration(days: 7));
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.of(context).pop(true); // Close the dialog
                  _fetchStatement();
                  setState(() {
                    selectedDuration = "7 Days";
                  });
                });
                return loadingDialog();
              },
            );
          },
        ),
        CustomFilterButton(
          title: "15 Days",
          isSelected: selectedDuration == "15 Days",
          onTap: () {
            toDate = DateTime.now();
            fromDate = toDate?.subtract(const Duration(days: 15));
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.of(context).pop(true); // Close the dialog
                  _fetchStatement();
                  setState(() {
                    selectedDuration = "15 Days";
                  });
                });
                return loadingDialog();
              },
            );
          },
        ),
        CustomFilterButton(
          title: "30 Days",
          isSelected: selectedDuration == "30 Days",
          onTap: () {
            toDate = DateTime.now();
            fromDate = toDate?.subtract(const Duration(days: 30));
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.of(context).pop(true); // Close the dialog
                  _fetchStatement();
                  setState(() {
                    selectedDuration = "30 Days";
                  });
                });
                return loadingDialog();
              },
            );
          },
        ),
        CustomFilterButton(
          title: "Filter",
          isSelected: selectedDuration == "Filter",
          onTap: () {
            showFilterCalendar(context);
          },
        ),
      ],
    );
  }

  Widget loanStatement() {
    return Expanded(
      child: Column(
        children: [
          accountDetailsView(),
          fullStatementListView(),
        ],
      ),
    );
  }

  Widget accountDetailsView() {
    return (loanStatementResponse != null)
        ? Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: context.backgroundColor,
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text("${context.localizations.accountNumber}: ", style: regularTextStyle(context.regularTextColor, true)),
                        Text("${selectedAccount?.accountNumber ?? ""}", style: regularTextStyle(context.regularTextColor, true)),
                      ],
                    ),
                    Text(
                      "${context.localizations.balanceOfDate} : ${DateTimeUtility.getFormatedDate(fromDate ?? DateTime.now(), DateTimeUtility.FORMAT_1)} ${context.localizations.to} ${DateTimeUtility.getFormatedDate(toDate ?? DateTime.now(), DateTimeUtility.FORMAT_1)}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: halfPadding),
                  ],
                ),
              ),
            ),
          )
        : Container();
  }

  Widget fullStatementListView() {
    List<LoanStatementDetails> loanStatementList = loanStatementResponse?.details ?? [];
    return (loanStatementList.isNotEmpty)
        ? Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding),
              child: Card(
                color: Palette.white,
                child: ListView.builder(
                  itemCount: loanStatementList.length,
                  itemBuilder: (context, index) {
                    LoanStatementDetails loanStatementObj = loanStatementList[index];
                    return LoanStatementItemRow(accountStatement: loanStatementObj);
                  },
                ),
              ),
            ),
          )
        : Container();
  }

  void _fetchStatement() {
    if (selectedAccount != null) {
      String toDateFormatted = DateFormat('yyyy-MM-dd').format(toDate!);
      String fromDateFormatted = DateFormat('yyyy-MM-dd').format(fromDate!);
      context.read<LoanBloc>().add(
            FetchLoanStatementEvent(
              selectedAccountNumber: selectedAccount!.accountNumber.toString(),
              fromDate: fromDateFormatted,
              toDate: toDateFormatted,
            ),
          );
    }
  }

  Future<void> showFilterCalendar(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.3,
          padding: const EdgeInsets.all(8.0),
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Filter",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("From Date"),
                          TextField(
                            maxLines: 1,
                            controller: fromDateController,
                            decoration: InputDecoration(
                              labelText: "Date",
                              floatingLabelAlignment: FloatingLabelAlignment.center,
                              filled: true,
                              prefixIcon: const Icon(Icons.calendar_today_rounded),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                            readOnly: true,
                            onTap: () {
                              _selectFromDate();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("To Date"),
                          TextField(
                            controller: toDateController,
                            maxLines: 1,
                            decoration: InputDecoration(
                              labelText: "Date",
                              floatingLabelAlignment: FloatingLabelAlignment.center,
                              filled: true,
                              prefixIcon: const Icon(Icons.calendar_today_rounded),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                            readOnly: true,
                            onTap: () {
                              _selectToDate();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  toDate = toDateController.text.isNotEmpty ? DateTime.tryParse(toDateController.text) : null;
                  fromDate = fromDateController.text.isNotEmpty ? DateTime.tryParse(fromDateController.text) : null;
                  if (toDate != null && fromDate != null && selectedAccount != null) {
                    _fetchStatement();
                    setState(() {
                      selectedDuration = "Filter";
                    });
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Text(
                    "Proceed",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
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
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        toDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Widget loadingDialog() {
    return const AlertDialog(
      content: SizedBox(
        height: 100,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(padding),
              child: Text(
                "Please Wait",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircularProgressIndicator(),
                Text("Requesting Statement"),
              ],
            )
          ],
        ),
      ),
    );
  }
}
