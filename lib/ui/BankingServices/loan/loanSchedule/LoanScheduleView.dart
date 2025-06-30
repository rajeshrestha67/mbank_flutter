import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanSchedule/LoanScheduleDetail.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanAccountStatement.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/widget/SelectLoanAccountWidget.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/widget/customFilterButton.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

const String tag = "Loan Schedule View";

class LoanScheduleView extends StatelessWidget {
  const LoanScheduleView({super.key});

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
        child: const LoanScheduleViewPage(),
      ),
    );
  }
}

class LoanScheduleViewPage extends StatefulWidget {
  const LoanScheduleViewPage({super.key});

  @override
  State<LoanScheduleViewPage> createState() => _LoanScheduleViewPageState();
}

class _LoanScheduleViewPageState extends State<LoanScheduleViewPage> {
  AccountDetail? selectedAccount;
  bool selectedAccountError = false;

  String selectedDuration = "7 Days";

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();


  @override
  void initState() {
    super.initState();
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
                    const SizedBox(height: margin),
                    selectedAccount == null ? const SizedBox.shrink() : LoanScheduleDetail(selectedAccount: selectedAccount!),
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
