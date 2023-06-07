import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../configs/Strings.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'bloc/AccountBloc.dart';

typedef void OnAccountSelected(AccountDetail accountDetails);

class AccountSpinnerView extends StatefulWidget {
  final OnAccountSelected onAccountSelected;

  const AccountSpinnerView({Key? key, required this.onAccountSelected})
      : super(key: key);

  @override
  State<StatefulWidget> createState() =>
      _AccountSelectorView(onAccountSelected);
}

bool _isObscure = false;
IconData iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
String selectAccountValue = '';
late AccountDetail selectedAccount;

class _AccountSelectorView extends State<AccountSpinnerView> {
  late OnAccountSelected onAccountSelected;

  _AccountSelectorView(this.onAccountSelected);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AccountRepository>(
            create: (context) => AccountRepository())
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AccountBloc>(
              create: (context) => AccountBloc(
                  accountRepository: context.read<AccountRepository>())
                //   ..add(FetchAccount()))
                ..add(FetchCustomerDetails()))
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
    });
  }

  Widget accountSpinnerView(List<AccountDetail> accountDetailsList) {
    List<String> accountNumberList = [];

    for (var element in accountDetailsList) {
      accountNumberList.add('${element.mainCode}');
    }
    if (selectAccountValue.isEmpty) {
      selectAccountValue = accountNumberList[0];
      selectedAccount = getPrimeryAccount(accountDetailsList);
      onAccountSelected(selectedAccount);
    }
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        height: 90,
        margin: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            border: Border.all(width: 0.2, color: Palette.black)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            accountFirstColumn(),
            const SizedBox(
              height: 5,
            ),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.only(
                      left: 10.0, right: 10.0, bottom: 10.0),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
                      items: accountNumberList.map((String item) {
                        return DropdownMenuItem(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(
                                  color: Palette.black,
                                  fontSize: Dimens.mediumTextSize,
                                  fontWeight: FontWeight.normal),
                            ));
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectAccountValue = newValue!;
                          selectedAccount = accountDetailsList[
                              accountNumberList.indexOf(newValue)];
                          onAccountSelected(selectedAccount);
                        });
                      },
                      value: selectAccountValue,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      isExpanded: true,
                    ),
                  )),
            ),
          ],
        ),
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
                  Text(
                    getText(),
                    style: const TextStyle(
                        color: Palette.black,
                        fontSize: Dimens.mediumTextSize,
                        fontWeight: FontWeight.normal),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: toggleObscure,
                    child: Icon(
                      iconData,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              child: Container(
                height: 30,
                color: Palette.primaryColor,
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 15.0, right: 15.0, top: 5.0, bottom: 5.0),
                    child: Text(
                      Strings.primary,
                      style: TextStyle(
                          color: Palette.white,
                          fontSize: Dimens.regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getText() {
    if (_isObscure) {
      return Strings.balanceInvisible;
    }
    return "some balance";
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
