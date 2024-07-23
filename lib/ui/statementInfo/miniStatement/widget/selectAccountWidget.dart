import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/constants/AccountType.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../configs/Strings.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../widgets/accounts/bloc/AccountBloc.dart';

typedef OnAccountSelected = void Function(AccountDetail accountDetails);

class SelectAccountWidget extends StatefulWidget {
  final OnAccountSelected onAccountSelected;

  const SelectAccountWidget({Key? key, required this.onAccountSelected})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _AccountSelectorView();
}

class _AccountSelectorView extends State<SelectAccountWidget> {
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
      height: MediaQuery.of(context).size.height * .1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          accountFirstColumn(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black, // Choose your border color
                  width: 1.0,         // Choose your border width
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
                        style: const TextStyle(
                            color: Palette.black,
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.w600),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectAccountValue = newValue!;
                      selectedAccount = accountDetailsList[
                      accountNumberList.indexOf(newValue)];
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
