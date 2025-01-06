import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../../network/apiResponse/LimitResponseDetail.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/AmountLimitRepository.dart';
import '../../network/repository/HomeRepository.dart';
import '../../support/ConfigConstants/AppConstants.dart';
import '../../support/utils/ToastUtils.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../dashboard/home/bloc/HomeBloc.dart';
import '../dashboard/home/bloc/HomeEvent.dart';
import '../widgets/accounts/bloc/AccountBloc.dart';
import '../widgets/accounts/bloc/AccountEvent.dart';
import '../widgets/accounts/repository/AccountRepository.dart';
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
          BlocProvider<CustomerDetailBloc>(
              create: (context) => HomeBloc(
                    homeRepository: context.read<HomeRepository>(),
                  )),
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchCustomerDetails();
    // _fetchUserDetails();
    // _fetchAmountLimitDetails();
    // AppLog.d("Customers details", '${_fetchCustomerDetails()}');
  }

  void _fetchCustomerDetails() {
    context.read<AccountBloc>().add(FetchCustomerDetails());
    AppLog.d("dispatch", "Dispatched");
  }

  /*Future<void> _fetchUserDetails() async{
    await Future.delayed(const Duration(milliseconds: 500));
    context.read<CustomerDetailBloc>().add(FetchUserDetail());
    AppLog.d("dispatch", "Dispatched");
  }*/
  void _fetchAmountLimitDetails() {
    if (customerAccountDetails.isNotEmpty &&
        customerAccountDetails.first.accountNumber!.isNotEmpty) {
      final accountNumber = customerAccountDetails.first.accountNumber;
      if (accountNumber != null) {
        context.read<AmountLimitBloc>().add(
          AmountLimitRequest(ProfileTypes.CustomerProfile, accountNumber),
        );
      }
    } else {
      AppLog.d("AmountLimitView", "Customer details are not yet loaded.");
    }
  }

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
      }
    } else if (state.status == Status.error) {
      Toastutils.showToast("Error fetching account data: ${state.message}");
    }
  }

  void _onCustomDetailsStateChange(BuildContext context, ApiResponseState state) {
    AppLog.d("CustomerState123", "State: ${state.status}");
    if (state.status == Status.loading) {
      AppLog.d("CustomerState", "Loading customer details...");
    } else if (state.status == Status.completed) {
      if (state.data is CustomerDetailResponse) {
        final fetchCustomerDetails = state.data as CustomerDetailResponse;
        if (fetchCustomerDetails.details?.accountDetail != null) {
          setState(() {
            customerAccountDetails.addAll(fetchCustomerDetails.details!.accountDetail!);
          });
          _fetchAmountLimitDetails();
        }
      }
    } else if (state.status == Status.error) {
      Toastutils.showToast("Error fetching customer data: ${state.message}");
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
                BlocListener<AccountBloc, ApiResponseState>(
                  listener: _onCustomDetailsStateChange,
                ),
              ],
              child: Text(
               customerAccountDetails.isNotEmpty? "Happy": "sad",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
