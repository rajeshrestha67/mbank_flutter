import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/ScheduleLoanDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/widget/SelectLoanAccountWidget.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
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
  ScheduleLoanDetails? scheduleLoanDetails;
  List<LoanScheduleDetails> loanScheduleDetailsList = [];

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
    return BlocListener<LoanBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status case GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status case GlobalApiStatus.completed) {
          LoadingDialog.hide(context);

          /// scheduled loan details
          if (state is FetchScheduledLoanDetailSuccessState) {
            setState(() {
              scheduleLoanDetails = state.data;
              context.read<LoanBloc>().add(FetchLoanScheduleEvent(selectedAccountNumber: selectedAccount?.accountNumber ?? ""));
            });
          }

          /// loan detail list
          if (state is FetchLoanScheduleSuccessState) {
            setState(() {
              loanScheduleDetailsList = state.data;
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
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Loan Schedule"),
            Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
              child: Card(
                child: Column(
                  children: [
                    selectAccount(),
                    const SizedBox(height: margin),
                    loanScheduleView(),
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
              AppLog.i(tag, "requesting api");
              context.read<LoanBloc>().add( FetchScheduleLoanDetailEvent(accountNumber: selectedAccount?.accountNumber ?? ""));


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

  Widget loanScheduleView() {
    return loanScheduleDetailsList.isNotEmpty
        ? Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Products",
                        style: semiMediumTextStyle(context.regularTextColor, false),
                      ),
                      Text(
                        "${scheduleLoanDetails?.product ?? ""}",
                        style: regularTextStyle(context.regularTextColor, true),
                      ),
                    ],
                  ),
                ),
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(halfPadding),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("A/c Number", style: regularTextStyle(context.regularTextColor, true)),
                                Text("${scheduleLoanDetails?.accountNumber ?? ""}"),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Issued On",
                                  style: regularTextStyle(context.regularTextColor, true),
                                ),
                                Text(
                                  "${scheduleLoanDetails?.issuedOn ?? ""}",
                                  style: regularTextStyle(context.regularTextColor, false),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: halfMargin),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Matures On", style: regularTextStyle(context.regularTextColor, true)),
                                Text("${scheduleLoanDetails?.maturesOn ?? ""}"),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Interest Type",
                                  style: regularTextStyle(context.regularTextColor, true),
                                ),
                                Text(
                                  "${scheduleLoanDetails?.interestType ?? ""}",
                                  style: regularTextStyle(context.regularTextColor, false),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: halfMargin),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Principal Installment", style: regularTextStyle(context.regularTextColor, true)),
                                Text("${scheduleLoanDetails?.principalInstallments ?? ""}"),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Duration",
                                  style: regularTextStyle(context.regularTextColor, true),
                                ),
                                Text(
                                  "${scheduleLoanDetails?.duration ?? ""}",
                                  style: regularTextStyle(context.regularTextColor, false),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: halfPadding, top: halfPadding, right: halfPadding, bottom: padding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Balance Amount",
                            style: semiMediumTextStyle(context.regularTextColor, false),
                          ),
                          Text(
                            "${context.localizations.currency} ${scheduleLoanDetails?.balance ?? ""}",
                            style: semiMediumTextStyle(Palette.red, false),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Disbursed Amount",
                            style: semiMediumTextStyle(context.regularTextColor, false),
                          ),
                          Text(
                            "${context.localizations.currency} ${scheduleLoanDetails?.disbursedAmount ?? ""}",
                            style: semiMediumTextStyle(Palette.red, false),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  color: context.primaryColor,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text('Date', style: regularTextStyle(Palette.white, true))),
                        Expanded(child: Text('Installment', style: regularTextStyle(Palette.white, true))),
                        Expanded(child: Text('Principal', style: regularTextStyle(Palette.white, true))),
                        Expanded(child: Text('Interest', style: regularTextStyle(Palette.white, true))),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: halfMargin),
                Expanded(
                  child: ListView.builder(
                      itemCount: loanScheduleDetailsList.length,
                      itemBuilder: (context, index) {
                        LoanScheduleDetails detail = loanScheduleDetailsList[index];
                        return scheduleItem(detail);
                      }),
                ),
              ],
            ),
          )
        : const NoDataFoundView();
  }

  Widget scheduleItem(LoanScheduleDetails detail) {
    return Row(
      children: [
        Expanded(child: Text(detail.scheduleDate ?? "")),
        Expanded(child: Text("${detail.scheduleAmount}")),
        Expanded(child: Text("${detail.principal}")),
        Expanded(child: Text("${detail.interest}")),
      ],
    );
  }
}
