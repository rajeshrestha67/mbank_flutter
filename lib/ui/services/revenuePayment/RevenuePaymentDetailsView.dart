import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/revenuePayment_bloc.dart';

class RevenuePaymentDetailsView extends StatefulWidget {
  final String voucherCode;
  final double amount;

  const RevenuePaymentDetailsView({super.key, required this.voucherCode, required this.amount});

  @override
  State<RevenuePaymentDetailsView> createState() => _RevenuePaymentDetailsViewState();
}

class _RevenuePaymentDetailsViewState extends State<RevenuePaymentDetailsView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GovernmentRevenueRepository>(
          create: (context) => GovernmentRevenueRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<RevenuePaymentBloc>(
            create: (context) => RevenuePaymentBloc(
              governmentRevenueRepository: context.read<GovernmentRevenueRepository>(),
            )..add(
                FetchRevenuePaymentDetails(
                  voucherCode: widget.voucherCode,
                  amount: widget.amount,
                ),
              ),
          ),
        ],
        child: RevenuePaymentDetailsViewPage(
          voucherCode: widget.voucherCode,
          amount: widget.amount,
        ),
      ),
    );
  }
}

class RevenuePaymentDetailsViewPage extends StatefulWidget {
  final String voucherCode;
  final double amount;

  const RevenuePaymentDetailsViewPage({super.key, required this.voucherCode, required this.amount});

  @override
  State<RevenuePaymentDetailsViewPage> createState() => _RevenuePaymentDetailsViewPageState();
}

class _RevenuePaymentDetailsViewPageState extends State<RevenuePaymentDetailsViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'Revenue Payment'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: BlocBuilder<RevenuePaymentBloc, GlobalApiResponseState>(
                  builder: (context, state) {
                    if (state.status == GlobalApiStatus.loading) {
                      return const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Please wait a moment"),
                          CircularProgressIndicator(),
                        ],
                      );
                    } else if (state.status == GlobalApiStatus.completed) {
                      return revenuePayment(state.data);
                    } else if (state.status == GlobalApiStatus.error) {
                      return Text("Oops! Something Went Wrong \n Please try again ${state.message}");
                    }
                    return Container(); // Fallback if no condition matches
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget revenuePayment(GovernmentRevenueResponse governmentRevenueResponse) {
    return Container(
      child: Column(
        children: [
          Text(governmentRevenueResponse.details!.hashResponse!.amount ?? ''),
        ],
      ),
    );
  }
}
