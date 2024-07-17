import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../../network/ErrorHandler.dart';
import '../../network/apiResponse/LimitResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/AmountLimitRepository.dart';
import '../../network/repository/HomeRepository.dart';
import '../../support/ConfigConstants/AppConstants.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/DialogManager.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../dashboard/home/bloc/HomeBloc.dart';
import '../dashboard/home/bloc/HomeEvent.dart';
import '../widgets/accounts/bloc/AccountBloc.dart';
import '../widgets/accounts/bloc/AccountEvent.dart';
import '../widgets/accounts/repository/AccountRepository.dart';
import 'bloc/AmountLimitBloc.dart';
import 'bloc/AmountLimitEvent.dart';

class AmountLimitView extends StatefulWidget {
  const AmountLimitView({Key? key}) : super(key: key);

  @override
  State<AmountLimitView> createState() => _AmountLimitViewState();
}

class _AmountLimitViewState extends State<AmountLimitView> {
  late LimitResponseDetail limitResponseDetail;

  late AccountDetail selectedAccount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider(create: (context) => AmountLimitRepository()),
            RepositoryProvider<HomeRepository>(
              create: (context) => HomeRepository(),
            ),
            RepositoryProvider<AccountRepository>(
              create: (context) => AccountRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AmountLimitBloc>(
                create: (context) => AmountLimitBloc(
                  amountLimitRepository: context.read<AmountLimitRepository>(),
                ),
              ),
              BlocProvider<CustomerDetailBloc>(
                create: (context) => HomeBloc(
                  homeRepository: context.read<HomeRepository>(),
                )..add(FetchUserDetail()),
              ),
              BlocProvider<AccountBloc>(
                create: (context) => AccountBloc(
                    accountRepository: context.read<AccountRepository>())
                  ..add(FetchCustomerDetails()),
              ),
            ],
            //child: _buildCustomerDetails(),
            child: Text('customer details'),
          ),
        ),
      ),
    );
  }

/*
  Widget _buildCustomerDetails() {
    return BlocBuilder<CustomerDetailBloc, ApiResponseState>(
      builder: (context, customerState) {
        if (customerState.status == Status.loading) {
          return const Center(child: CircularProgressIndicator());
        } else if (customerState.status == Status.completed) {
          return BlocBuilder<AccountBloc, ApiResponseState>(
            builder: (context, accountState) {
              if (accountState.status == Status.loading) {
                return const Center(child: CircularProgressIndicator());
              } else if (accountState.status == Status.completed) {
                return customerDetailsAccountNumber(
                    customerState.data, accountState.data);
              } else if (accountState.status == Status.error) {
                return const Text("Error fetching account details");
              } else {
                return const SizedBox.shrink();
              }
            },
          );
        } else if (customerState.status == Status.error) {
          return const Text("Error fetching customer details");
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
*/

 /* Widget customerDetailsAccountNumber(
      CustomerDetails userDetails, List<AccountDetail> accountDetailsList) {
    selectedAccount = getPrimaryAccount(accountDetailsList);

    return BlocBuilder<AmountLimitBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.completed) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) {
              showAmountLimit(context, state.data);
            },
          );
        } else if (state.status == Status.error) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            DialogManager.showErrorDialog(
                title: "Error", description: "Invalid data");
            LoadingDialog.hide(context);
            Toastutils.showToast(state.exception.message);
            ErrorHandler.handleError(state.exception);
          });
        }
        return GestureDetector(
          onTap: () {
            context.read<AmountLimitBloc>().add(
                  AmountLimitRequest(
                    ProfileTypes.CustomerProfile,
                    selectedAccount.accountNumber as String,
                  ),
                );
          },
          child: const Center(
            child: Text(
              "Click Me",
              style: TextStyle(fontSize: 55),
            ),
          ),
        );
      },
    );
  }*/

  void showAmountLimit(BuildContext context, LimitResponse data) {
    limitResponseDetail = data.detail!;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AmountLimitViewPage(limitResponseDetail: limitResponseDetail);
      },
    );
  }

  AccountDetail getPrimaryAccount(List<AccountDetail> accountDetailsList) {
    for (var element in accountDetailsList) {
      if (element.primary == "true") {
        return element;
      }
    }
    return accountDetailsList[0];
  }
}

class AmountLimitViewPage extends StatefulWidget {
  final LimitResponseDetail limitResponseDetail;

  const AmountLimitViewPage({super.key, required this.limitResponseDetail});

  @override
  State<AmountLimitViewPage> createState() => _AmountLimitViewPageState();
}

class _AmountLimitViewPageState extends State<AmountLimitViewPage> {
  late LimitResponseDetail limitResponseDetail;
  late double amountLimit;

  double linearWidth = 200.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    limitResponseDetail = widget.limitResponseDetail;
    amountLimit = limitResponseDetail.usedDailyAmount! /
        limitResponseDetail.dailyAmountLimit!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(
              titleName: 'My Limit',
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: padding,
                  top: padding,
                  right: padding,
                  bottom: 65,
                ),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        Strings.transactionLimit,
                        style: const TextStyle(
                            fontFamily: Strings.fontFamily,
                            fontSize: mediumTextSize,
                            fontWeight: FontWeight.normal),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(
                      height: 10,
                      color: Palette.green,
                      thickness: 1,
                      indent: 10,
                      //Spacing at the top of divider.
                      endIndent: 10, //
                    ),
                    const SizedBox(height: 12),
                    maxLimitPerTransaction(),
                    const SizedBox(height: 12),
                    dailyLimit(),
                    const SizedBox(height: 12),
                    monthlyTransaction(),
                    const SizedBox(
                      height: 12,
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

  Widget maxLimitPerTransaction() {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 2,
          ),
        ],
        color: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          children: [
            Text(
              Strings.maxAmountPerTransaction,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              AppLocalizations.of(context)!.currency +
                  limitResponseDetail.perTransactionLimit.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyLimit() {
    final headingColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 2,
          ),
        ],
        color: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Daily Limit",
              style: mediumTextStyle(headingColor!),
            ),
            const SizedBox(
              height: 32,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Strings.dailyAmount,
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.currency +
                      limitResponseDetail.dailyAmountLimit!.toString(),
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            SizedBox(
              width: linearWidth,
              child: LinearProgressIndicator(
                value: limitResponseDetail.usedDailyAmount! /
                    limitResponseDetail.dailyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${Strings.available}: Rs${limitResponseDetail.dailyAmountLimit!}",
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  "${Strings.used}: ${AppLocalizations.of(context)!.currency} ${limitResponseDetail.usedDailyAmount!.toString()}",
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 36,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Strings.transactionPerDay,
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  limitResponseDetail.dailyCountLimit!.toString(),
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            SizedBox(
              width: linearWidth,
              child: LinearProgressIndicator(
                value: limitResponseDetail.usedDailyCount! /
                    limitResponseDetail.dailyCountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${Strings.available}: ${limitResponseDetail.remainingDailyCount!}",
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  "${Strings.used}: ${limitResponseDetail.usedDailyCount!.toString()}",
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget monthlyTransaction() {
    final headingColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 2,
          ),
        ],
        color: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Monthly Limit",
              style: mediumTextStyle(headingColor!),
            ),
            const SizedBox(
              height: 32,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Strings.monthlyAmount,
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.currency +
                      limitResponseDetail.monthlyAmountLimit!.toString(),
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            SizedBox(
              width: linearWidth,
              child: LinearProgressIndicator(
                value: limitResponseDetail.usedMonthlyAmount! /
                    limitResponseDetail.monthlyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${Strings.available}: ${AppLocalizations.of(context)!.currency} ${limitResponseDetail.monthlyAmountLimit!}",
                  style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  "${Strings.used}: ${AppLocalizations.of(context)!.currency} ${limitResponseDetail.usedMonthlyAmount!.toString()}",
                  style: const TextStyle(
                      fontFamily: Strings.fontFamily,
                      fontSize: regularTextSize,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 36,
            ),
          ],
        ),
      ),
    );
  }
}
