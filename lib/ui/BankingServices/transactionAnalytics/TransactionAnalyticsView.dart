import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/TransactionAnalyticsResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/TransactionAnalyticsRepository.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/transactionAnalytics/bloc/TransactionAnalyticsBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/transactionAnalytics/widget/CustomContainer.dart';
import 'package:mbank_app_flutter/ui/BankingServices/transactionAnalytics/widget/CustomPieChart.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';


class TransactionAnalyticsView extends StatelessWidget {
  const TransactionAnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TransactionAnalyticsRepository>(
          create: (context) => TransactionAnalyticsRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<TransactionAnalyticsBloc>(
            create: (context) => TransactionAnalyticsBloc(
              transactionAnalyticsRepository:
                  context.read<TransactionAnalyticsRepository>(),
            )..add(FetchTransactionAnalyticsDetails()),
          ),
        ],
        child: const TransactionAnalyticsViewPage(),
      ),
    );
  }
}

class TransactionAnalyticsViewPage extends StatefulWidget {
  const TransactionAnalyticsViewPage({super.key});

  @override
  State<TransactionAnalyticsViewPage> createState() =>
      _TransactionAnalyticsViewPageState();
}

class _TransactionAnalyticsViewPageState
    extends State<TransactionAnalyticsViewPage> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
          child: Stack(
            children: [
              CurvedToolBar(titleName: 'Transaction Analytics'),
              Padding(
                padding: const EdgeInsets.only(
                    top: curvedToolbarBottomMargin,
                    left: halfPadding,
                    right: halfPadding),
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(halfPadding),
                    child: BlocBuilder<TransactionAnalyticsBloc, GlobalApiResponseState>(
                      builder: (context, state) {
                        if (state.status == GlobalApiStatus.loading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (state.status == GlobalApiStatus.completed) {
                          return transactionAnalyticsDetails(state.data);
                        } else if (state.status == GlobalApiStatus.error) {
                          return const NoDataFoundView();
                        }
                        return Container(); // Fallback if no condition matches
                      },
                    ),
                  ),
                ),
              ),
              // Container(
              //   color: context.backgroundColor,
              //   child: Column(
              //     children: [
              //
              //     ],
              //   ),
              // )
            ],
          )
      ),
    );
  }

  Widget transactionAnalyticsDetails(TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    final incoming = transactionAnalyticsResponseDetails.incomingTotal?.toDouble() ?? 0.0;
    final outgoing = transactionAnalyticsResponseDetails.outgoingTotal?.toDouble() ?? 0.0;
    final total = incoming + outgoing;
// Prevent division by zero
    final incomingPercentage = total > 0 ? (incoming / total) * 100 : 0.0;
    final outgoingPercentage = total > 0 ? (outgoing / total) * 100 : 0.0;

    return Padding(
      padding: const EdgeInsets.only(
        // left: extraSmallPadding,
        top: halfPadding,
        // right: extraSmallPadding,
      ),
      child: Column(
        children: [
          GridView(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
              childAspectRatio: 0.8,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              CustomPieChart(
                backgroundColor: const Color(0xff7cb3f6),
                chartColor: Colors.greenAccent.shade200,
                title: "Incoming Details",
                totalAmount: incoming,
                percentage: incomingPercentage,
              ),
              CustomPieChart(
                backgroundColor: const Color(0xfff6b885),
                chartColor: const Color(0xfffd7b79),
                title: "Outgoing Details",
                totalAmount: outgoing,
                percentage: outgoingPercentage,
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Expanded(
            child: Container(
              // height: MediaQuery.of(context).size.height,
              // width: MediaQuery.of(context).size.width,
              // decoration: BoxDecoration(
              //   boxShadow: [
              //     BoxShadow(
              //       spreadRadius: 0,
              //       blurRadius: 8,
              //       color: Theme.of(context).shadowColor,
              //     ),
              //   ],
              //   borderRadius: BorderRadius.circular(10.0),
              //   color: Theme.of(context).colorScheme.onPrimaryContainer,
              // ),
              child: configureTabLayout(transactionAnalyticsResponseDetails),
            ),
          ),
        ],
      ),
    );
  }

  Widget configureTabLayout(
      TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: extraSmallPadding, horizontal: extraSmallPadding),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Align(
              alignment: Alignment.center,
              child: TabBar(
                controller: tabController,
                labelColor: Theme.of(context).textTheme.bodySmall!.color,
                isScrollable: false,
                labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
                  dividerHeight:0,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Palette.white,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                unselectedLabelColor:
                    Theme.of(context).textTheme.bodyLarge!.color,
                labelStyle: const TextStyle(fontSize: 13),
                tabs: const [
                  Tab(
                    text: "Income",
                  ),
                  Tab(
                    text: "Expenses",
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              child: TabBarView(
                controller: tabController,
                children: [
                  incomeInfo(transactionAnalyticsResponseDetails),
                  expensesInfo(transactionAnalyticsResponseDetails),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget incomeInfo(
      TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    return ListView.builder(
      itemCount: transactionAnalyticsResponseDetails.incomingDetails!.length,
      itemBuilder: (context, index) {
        return CustomContainer(
          title: transactionAnalyticsResponseDetails
              .incomingDetails![index].title
              .toString(),
          amount: transactionAnalyticsResponseDetails
              .incomingDetails![index].amount!
              .toDouble(),
          totalAmount:
              transactionAnalyticsResponseDetails.incomingTotal!.toDouble(),
        );
      },
    );
  }

  Widget expensesInfo(
      TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    return ListView.builder(
      itemCount: transactionAnalyticsResponseDetails.outgoingDetails!.length,
      itemBuilder: (context, index) {
        return CustomContainer(
          title: transactionAnalyticsResponseDetails
              .outgoingDetails![index].title
              .toString(),
          amount: transactionAnalyticsResponseDetails
              .outgoingDetails![index].amount!
              .toDouble(),
          totalAmount:
              transactionAnalyticsResponseDetails.outgoingTotal!.toDouble(),
        );
      },
    );
  }
}
