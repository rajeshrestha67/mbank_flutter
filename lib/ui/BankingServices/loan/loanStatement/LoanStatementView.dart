import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanAccountStatement.dart';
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
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Loan Statement"),
            Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
              child: Card(
                child: Column(
                  children: [
                    selectAccount(),
                    days(),
                    const SizedBox(height: margin),
                    selectedAccount == null
                        ? const Center(child: Text('Please select an account.'))
                        : LoanAccountStatement(
                            selectedAccount: selectedAccount!.accountNumber.toString(),
                            fromDate: DateFormat('yyyy-MM-dd').format(fromDate!),
                            toDate: DateFormat('yyyy-MM-dd').format(toDate!),
                          ),
                  ],
                ),
              ),
            ),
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
            });
          });
        },
      ),
    );
  }

  Widget days() {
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
