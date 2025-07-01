import 'dart:convert';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/constants/AccountType.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';

typedef OnAccountSelected = void Function(AccountDetail accountDetails);

class SelectLoanAccountWidget extends StatefulWidget {
  final OnAccountSelected onAccountSelected;

  const SelectLoanAccountWidget({Key? key, required this.onAccountSelected}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _AccountSelectorView();
}

class _AccountSelectorView extends State<SelectLoanAccountWidget> {
  String selectAccountValue = '';
  late AccountDetail selectedAccount;

  _AccountSelectorView();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CustomerDetailBloc>(
            create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())
              //   ..add(FetchAccount()))
              ..add(
                FetchCustomerDetailFromDBEvent(),
              ),
          ),
        ],
        child: spinner(),
      ),
    );
  }

  Widget spinner() {
    return BlocBuilder<CustomerDetailBloc, GlobalApiResponseState>(
      builder: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          //return const CircularProgressIndicator();
          return Container();
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is FetchCustomerDetailFromDbSuccessState) {
            return accountSpinnerView(state.data);
          } else {
            return Container();
          }
        } else if (state.status == GlobalApiStatus.error) {
          return Container();
        } else {
          return Container();
        }
      },
    );
  }

  Widget accountSpinnerView(CustomerDetails customerDetails) {
    List<AccountDetail> accountDetailsList = customerDetails.accountDetail ?? [];
    List<AccountDetail> accountList = [];
    List<String> accountNumberList = [];

    AppLog.i("SelectLoanAccountWidget", "Loan data: ${jsonEncode(accountDetailsList)}");


    for (var element in accountDetailsList) {
      if ((element.accountType!) == loanAccount) {
        if(!accountNumberList.contains('${element.mainCode}')){
          accountNumberList.add('${element.mainCode}');
          accountList.add(element);
        }
      }
    }
    if (selectAccountValue.isEmpty && accountList.isNotEmpty) {
      selectedAccount = accountList[0];
      selectAccountValue = selectedAccount.mainCode!;
      widget.onAccountSelected(selectedAccount);
    }

    print("Dropdown value: $selectAccountValue");
    print("Dropdown items: $accountNumberList");
    print("Matching values: ${accountNumberList.where((e) => e == selectAccountValue).length}");

    return SizedBox(
      height: MediaQuery.of(context).size.height * .1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          accountFirstColumn(),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black, // Choose your border color
                width: .8, // Choose your border width
              ),
              borderRadius: BorderRadius.circular(16), // Optional: add border radius
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton2(
                value: selectAccountValue,
                isExpanded: true,
                items: accountNumberList.map((String item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(color: Palette.black, fontSize: regularTextSize, fontFamily: Strings.fontFamily, fontWeight: FontWeight.w400),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectAccountValue = newValue!;
                    selectedAccount = accountList[accountNumberList.indexOf(newValue)];
                    widget.onAccountSelected(selectedAccount);
                  });
                },
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    color: Palette.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                iconStyleData: const IconStyleData(
                  iconEnabledColor: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget accountFirstColumn() {
    return const Expanded(
      child: Text(
        "Select Account",
        style: TextStyle(
          fontSize: 18,
        ),
      ),
    );
  }

  AccountDetail getPrimeryAccount(List<AccountDetail> accountDetailsList) {
    for (var element in accountDetailsList) {
      if (element.primary == "true") {
        return element;
      }
    }
    return accountDetailsList[0];
  }
}
