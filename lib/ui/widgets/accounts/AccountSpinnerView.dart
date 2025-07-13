import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/constants/AccountType.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';

typedef OnAccountSelected = void Function(AccountDetail accountDetails);

class AccountSpinnerView extends StatefulWidget {
  final OnAccountSelected onAccountSelected;

  const AccountSpinnerView({Key? key, required this.onAccountSelected}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _AccountSelectorView();
}

class _AccountSelectorView extends State<AccountSpinnerView> {
  bool _isObscure = false;
  late IconData iconData;

  String selectAccountValue = '';
  late AccountDetail selectedAccount;

  _AccountSelectorView();

  @override
  void initState() {
    super.initState();
    iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          /* BlocProvider<AccountBloc>(
              create: (context) => AccountBloc(accountRepository: context.read<AccountRepository>())..add(FetchCustomerDetailsFromDB())),*/
          BlocProvider<CustomerDetailBloc>(
              create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())..add(FetchCustomerDetailFromDBEvent()))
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
          return accountView(state.data);
        } else if (state.status == GlobalApiStatus.error) {
          return Container();
        } else {
          return Container();
        }
      },
    );
  }

  Widget accountView(CustomerDetails customerDetails) {
    List<AccountDetail> accountDetailsList = customerDetails.accountDetail ?? [];
    List<String> accountNumberList = [];

    for (var element in accountDetailsList) {
      if ((element.accountType!) != loanAccount) {
        accountNumberList.add('${element.mainCode}');
      }
      //accountNumberList.add('${element.mainCode}');
    }
    if (selectAccountValue.isEmpty) {
      selectedAccount = getPrimeryAccount(accountDetailsList);
      selectAccountValue = selectedAccount.mainCode!;
      widget.onAccountSelected(selectedAccount);
    }
    return Container(
      // height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(accountSpinnerCardRadius),
        border: Border.all(color: Palette.black, width: 1),
        color: Palette.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: halfPadding, top: halfPadding, right: halfPadding),
            child: balanceAndAccountTypeView(),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton2(
              value: selectAccountValue,
              isExpanded: true,
              items: accountNumberList.map((String item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: regularTextStyle(Palette.black, true),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(
                  () {
                    selectAccountValue = newValue!;
                    selectedAccount = accountDetailsList[accountNumberList.indexOf(newValue)];
                    widget.onAccountSelected(selectedAccount);
                  },
                );
              },
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  color: Palette.textColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              iconStyleData: const IconStyleData(iconEnabledColor: Colors.black),
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
        ],
      ),
    );
  }

  Widget balanceAndAccountTypeView() {
    return Container(
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Text(
                  _isObscure ? Strings.balanceInvisible : "${Strings.currency} ${selectedAccount.availableBalance!}",
                  style: regularTextStyle(Palette.textColor, true),
                ),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: toggleObscure,
                  child: Icon(
                    iconData,
                    size: 20,
                    color: Palette.textColor,
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Text(
                AppLocalizations.of(context)!.primary,
                style: regularTextStyle(Palette.textColor, true),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getBalance() {
    if (_isObscure) {
      return Strings.balanceInvisible;
    }
    return "${Strings.currency} ${selectedAccount.availableBalance!}";
  }

  String getAccountText(String item) {
    if (_isObscure) {
      return Strings.accountNumberInvisible;
    }
    return item;
  }

  void toggleObscure() {
    setState(() {
      _isObscure = !_isObscure;
    });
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
