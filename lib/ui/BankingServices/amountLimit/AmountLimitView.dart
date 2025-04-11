import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountBloc.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';
import 'bloc/AmountLimitBloc.dart';
import 'bloc/AmountLimitEvent.dart';

class AmountLimitView extends StatelessWidget {
  const AmountLimitView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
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
         /* BlocProvider<CustomerDetailBloc>(
              create: (context) => HomeBloc(
                    homeRepository: context.read<HomeRepository>(),
                  )),*/
          BlocProvider<AccountBloc>(
              create: (context) => AccountBloc(
                  accountRepository: context.read<AccountRepository>())),
        ],
        //child: _buildCustomerDetails(),
        child: const AmountLimitViewPage(),
      ),
    );
  }
}

class AmountLimitViewPage extends StatefulWidget {
  const AmountLimitViewPage({super.key});

  @override
  State<AmountLimitViewPage> createState() => _AmountLimitViewPageState();
}

class _AmountLimitViewPageState extends State<AmountLimitViewPage> {
  List<LimitResponseDetail> limitResponseDetail = [];
  List<AccountDetail> customerAccountDetails = [];
  bool _isDataLoaded = false;  // Flag to track when all data is loaded

  @override
  void initState() {
    super.initState();
    _fetchCustomerDetails();
  }

  // Fetch customer details from the AccountBloc
  void _fetchCustomerDetails() {
    context.read<AccountBloc>().add(FetchCustomerDetails());
    AppLog.d("dispatch", "Dispatched to fetch customer details");
  }

  // Trigger the AmountLimit API call after customer details are fetched
  void _fetchAmountLimitDetails() {
    if (customerAccountDetails.isNotEmpty &&
        customerAccountDetails.first.accountNumber!.isNotEmpty) {
      final accountNumber = customerAccountDetails.first.accountNumber;
      if (accountNumber != null) {
        context.read<AmountLimitBloc>().add(
          AmountLimitRequest(ProfileTypes.CustomerProfile, accountNumber),
        );
        AppLog.d("dispatch", "Dispatched AmountLimitRequest");
      }
    } else {
      AppLog.d("AmountLimitView", "Customer details are not yet loaded.");
    }
  }

  // Listener for Account state changes (API response for amount limit)
  void _onAccountStateChange(BuildContext context, ApiResponseState state) {
    if (state.status == Status.loading) {
      AppLog.d("AccountState", "Loading account data...");
    } else if (state.status == Status.completed) {
      if (state.data is LimitResponse) {
        final fetchLimitAmount = state.data as LimitResponse;
        AppLog.d("dispatch inside account state change", "Dispatched");
        setState(() {
          limitResponseDetail.add(fetchLimitAmount.detail!);
        });
        AppLog.d("AccountState", "Account data fetched successfully.");
        // Once both customer and limit data are fetched, update _isDataLoaded flag
        _checkDataLoaded();
      }
    } else if (state.status == Status.error) {
      Toastutils.showToast("Error fetching account data: ${state.message}");
    }
  }

  // Listener for Customer details state changes
  void _onCustomDetailsStateChange(BuildContext context, GlobalApiResponseState state) {
    if (state.status == GlobalApiStatus.loading) {
      AppLog.d("CustomerState", "Loading customer details...");
    } else if (state.status == GlobalApiStatus.completed) {
      AppLog.d("CustomerState123", "Completed with data: ${state.data}");
      if (state.data is CustomerDetails) {
        final fetchCustomerDetails = state.data as CustomerDetails;
        if (fetchCustomerDetails.accountDetail != null) {
          setState(() {
            customerAccountDetails.addAll(fetchCustomerDetails.accountDetail!);
            AppLog.d("CustomerAccountDetails", "Updated: ${customerAccountDetails.length}");
          });
          // Add a delay to simulate waiting for API response before fetching the amount limit
          Future.delayed(const Duration(seconds: 2), () {
            _fetchAmountLimitDetails();
          });
        } else {
          AppLog.d("CustomerState123", "Account details are null");
        }
      }
    } else if (state.status == GlobalApiStatus.error) {
      Toastutils.showToast("Error fetching customer data: ${state.message}");
    }
  }

  // Check if both customer and limit data have been loaded
  void _checkDataLoaded() {
    if (customerAccountDetails.isNotEmpty && limitResponseDetail.isNotEmpty) {
      setState(() {
        _isDataLoaded = true;  // Set the flag to true when all data is loaded
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(titleName: 'Amount Limit'),
            MultiBlocListener(
              listeners: [
                BlocListener<AmountLimitBloc, ApiResponseState>(
                  listener: _onAccountStateChange,
                ),
                BlocListener<AccountBloc, GlobalApiResponseState>(
                  listener: _onCustomDetailsStateChange,
                ),
              ],
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: _isDataLoaded  // Show the actual view only when data is loaded
                    ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    maxLimitPerTransaction(),
                    const SizedBox(height: 10),
                    countTransaction(),
                    const SizedBox(height: 10),
                    dailyAmountTransaction(),
                    const SizedBox(height: 10),
                    monthlyTransaction(),
                    const SizedBox(height: 10),
                  ],
                )
                    : Center(
                  child: CircularProgressIndicator(),  // Show loading indicator while data is loading
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widgets for displaying various limits and progress
  Widget maxLimitPerTransaction() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            Strings.maxAmountPerTransaction,
            style: const TextStyle(
                fontFamily: Strings.fontFamily,
                fontSize: regularTextSize,
                fontWeight: FontWeight.normal),
          ),
          Text(
            Strings.rs + limitResponseDetail.first.perTransactionLimit.toString(),
            style: const TextStyle(
                fontFamily: Strings.fontFamily,
                fontSize: mediumTextSize,
                fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }

  Widget countTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionCountForToday,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 5),
            LinearProgressIndicator(
              value: limitResponseDetail.first.usedDailyCount! /
                  limitResponseDetail.first.dailyCountLimit!,
              backgroundColor: Palette.grey,
              valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
            ),
            Text(
              limitResponseDetail.first.usedDailyCount!.toString() +
                  Strings.outOf +
                  limitResponseDetail.first.dailyCountLimit!.toString() +
                  Strings.transactions,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingCountLimit +
                  limitResponseDetail.first.remainingDailyCount!.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyAmountTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionAmountForToday,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 5),
            Center(
              child: LinearProgressIndicator(
                value: limitResponseDetail.first.usedDailyAmount! /
                    limitResponseDetail.first.dailyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            Text(
              limitResponseDetail.first.usedDailyAmount.toString() +
                  Strings.outOf +
                  limitResponseDetail.first.dailyAmountLimit.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingDailyAmountLimit +
                  limitResponseDetail.first.remainingDailyAmount.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget monthlyTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionAmountForThisMonth,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 5),
            Center(
              child: LinearProgressIndicator(
                value: limitResponseDetail.first.usedMonthlyAmount! /
                    limitResponseDetail.first.monthlyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            Text(
              limitResponseDetail.first.usedMonthlyAmount.toString() +
                  Strings.outOf +
                  limitResponseDetail.first.monthlyAmountLimit.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingMonthlyAmountLimit +
                  limitResponseDetail.first.remainingMonthlyAmount.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}


