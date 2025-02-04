import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/constants/AccountType.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'bloc/AccountBloc.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

typedef OnAccountSelected = void Function(AccountDetail accountDetails);

class AccountSpinnerView extends StatefulWidget {
  final OnAccountSelected onAccountSelected;

  const AccountSpinnerView({Key? key, required this.onAccountSelected})
      : super(key: key);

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
        RepositoryProvider<AccountRepository>(
          create: (context) => AccountRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AccountBloc>(
            create: (context) => AccountBloc(
                accountRepository: context.read<AccountRepository>())
              //   ..add(FetchAccount()))
              ..add(
                FetchCustomerDetails(),
              ),
          ),
        ],
        child: spinner(),
      ),
    );
  }

  Widget spinner() {
    return BlocBuilder<AccountBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          //return const CircularProgressIndicator();
          return Container();
        } else if (state.status == Status.completed) {
          return accountSpinnerView(state.data);
        } else if (state.status == Status.error) {
          return const Text("There is an error");
        } else {
          return Container();
        }
      },
    );
  }

  // Widget accountSpinnerView(List<AccountDetail> accountDetailsList) {
  Widget accountSpinnerView(CustomerDetails customerDetails) {
    List<AccountDetail> accountDetailsList =
        customerDetails.accountDetail ?? [];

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
      height: 90,
      // margin: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(accountSpinnerCardRadius),
        color: Theme.of(context).colorScheme.primary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          accountFirstColumn(),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton2(
                value: selectAccountValue,
                isExpanded: true,
                items: accountNumberList.map((String item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(
                          color: Palette.white,
                          fontSize: regularTextSize,
                          fontFamily: Strings.fontFamily,
                          fontWeight: FontWeight.w600),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(
                    () {
                      selectAccountValue = newValue!;
                      selectedAccount = accountDetailsList[
                          accountNumberList.indexOf(newValue)];
                      widget.onAccountSelected(selectedAccount);
                    },
                  );
                },
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                iconStyleData: const IconStyleData(
                  iconEnabledColor: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget accountFirstColumn() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: Text(
                      _isObscure
                          ? Strings.balanceInvisible
                          : "${Strings.currency} ${selectedAccount.availableBalance!}",
                      style: const TextStyle(
                          color: Palette.white,
                          fontSize: mediumTextSize,
                          fontFamily: Strings.fontFamily,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                    onTap: toggleObscure,
                    child: Icon(
                      iconData,
                      size: 20,
                      color: Palette.white,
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
                  style: const TextStyle(
                      color: Palette.white,
                      fontSize: regularTextSize,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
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
