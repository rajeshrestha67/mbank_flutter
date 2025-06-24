import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/TransactionAnalyticsResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/TransactionAnalyticsRepository.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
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
      backgroundColor: context.backgroundColor,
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
                  color: context.surfaceColor,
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
            height: padding,
          ),
          Expanded(
            child: Container(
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
    return Column(
      children: [
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(vertical: extraSmallPadding, horizontal: extraSmallPadding),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Align(
            alignment: Alignment.center,
            child: TabBar(
              controller: tabController,
              labelColor: Colors.grey[700],
              isScrollable: false,
              labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
              dividerHeight:0,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Palette.white,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: Colors.grey[700],
              labelStyle: semiMediumTextStyle(Colors.white, false),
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
        const SizedBox(height: halfPadding,),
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
    );
  }

  Widget incomeInfo(TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    final incomingDetails = transactionAnalyticsResponseDetails.incomingDetails ?? [];
    final totalAmount = transactionAnalyticsResponseDetails.incomingTotal?.toDouble() ?? 0.0;
    return ListView.builder(
      itemCount: incomingDetails.length,
      itemBuilder: (context, index) {
        final item = incomingDetails[index];
        return CustomContainer(
          title: item.title ?? "",
          amount: item.amount?.toDouble() ?? 0.0,
          totalAmount: totalAmount,
        );
      },
    );
  }

  Widget expensesInfo(TransactionAnalyticsResponseDetails transactionAnalyticsResponseDetails) {
    final outgoingDetails = transactionAnalyticsResponseDetails.outgoingDetails ?? [];
    final outgoingTotal = transactionAnalyticsResponseDetails.outgoingTotal?.toDouble() ?? 0.0;
    return ListView.builder(
      itemCount: outgoingDetails.length,
      itemBuilder: (context, index) {
        final item = outgoingDetails[index];
        return CustomContainer(
          title: item.title ?? "",
          amount: item.amount?.toDouble() ?? 0.0,
          totalAmount: outgoingTotal
        );
      },
    );
  }
}
