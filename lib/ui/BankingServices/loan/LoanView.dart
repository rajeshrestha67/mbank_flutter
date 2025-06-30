import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanInfo/LoanInfoView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanSchedule/LoanScheduleView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanStatementView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/pojo/LoanMenuPojo.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';

import '../../../configs/Dimens.dart';

class LoanView extends StatefulWidget {
  const LoanView({super.key});

  @override
  State<LoanView> createState() => _LoanViewState();
}

class _LoanViewState extends State<LoanView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
          ],
          child: MultiBlocProvider(providers: [
            BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())),
          ], child: const LoanPage()),
        ),
      ),
    );
  }
}

class LoanPage extends StatefulWidget {
  const LoanPage({super.key});

  @override
  State<LoanPage> createState() => _LoanPageState();
}

class _LoanPageState extends State<LoanPage> {
  CustomerDetails? customerDetails;

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: context.localizations.loan),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: mainView(),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget mainView() {
    return BlocBuilder<CustomerDetailBloc, GlobalApiResponseState>(
      builder: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is FetchCustomerDetailFromDbSuccessState) {
            customerDetails = state.data;
            if (customerDetails != null) {
              return checkIfHasLoanAccount(customerDetails!) ? loadLoanMenu() : noLoanData();
            } else {
              return noLoanData();
            }
          } else {
            return noLoanData();
          }
        } else if (state.status == GlobalApiStatus.error) {
          return noLoanData();
        } else {
          return noLoanData();
        }
      },
    );
  }

  Widget noLoanData() {
    return Text(
      "No loan account linked with this account",
      style: regularTextStyle(context.regularTextColor, false),
    );
  }

  bool checkIfHasLoanAccount(CustomerDetails customerDetails) {
    List<AccountDetail> accountDetail = customerDetails.accountDetail ?? [];
    bool hasLoan = false;

    AppLog.i("LoanView", "Loan data: ${jsonEncode(accountDetail)}");

    for (var details in accountDetail) {
      if (details.accountType?.toLowerCase() == "loan") {
        hasLoan = true;
        break;
      }
    }
    return hasLoan;
  }

  Widget loadLoanMenu() {
    List<LoanMenuPojo> loanMenu = [
      LoanMenuPojo(1, "Loan information", "assets/icons/ic_loan_statement.png"),
      LoanMenuPojo(2, "Loan Schedule", "assets/icons/ic_transaction_history.png"),
      LoanMenuPojo(3, "Loan Statement", "assets/icons/ic_statement.png"),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: padding),
      child: GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        children: List.generate(loanMenu.length, (index) {
          return GestureDetector(
            onTap: () {
              goToPage(loanMenu[index], context);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Palette.primaryColor.withOpacity(0.1),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Image.asset(
                          loanMenu[index].image,
                          fit: BoxFit.cover,
                          width: 35,
                          height: 35,
                          color: context.iconColor,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  loanMenu[index].title,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: regularTextStyle(context.regularTextColor, false),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  void goToPage(LoanMenuPojo loanMenu, BuildContext context) {
    Widget page;
    switch (loanMenu.id) {
      case 1:
        page = LoanInfoView(customerDetails: customerDetails);
        break;
      case 2:
        page = const LoanScheduleView();
        break;
      case 3:
        page = const LoanStatementView();
        break;
      default:
        page = Container(); // default item when no matching category found
    }
    navigateToPage(context, page);
  }
}
