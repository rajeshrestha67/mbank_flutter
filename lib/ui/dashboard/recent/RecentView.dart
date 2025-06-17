import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/Respository/TransactionHistoryRepository.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryBloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryState.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentDetailView.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentItemView.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FilePdfView.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FileViewer.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';
import '../../../configs/Dimens.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../widget/BankBannerView.dart';

class RecentView extends StatefulWidget {
  const RecentView({super.key});

  @override
  State<RecentView> createState() => RecentViewState();
}

class RecentViewState extends State<RecentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<TransactionHistoryRepository>(
              create: (context) => TransactionHistoryRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<TransactionHistoryBloc>(
                create: (context) => TransactionHistoryBloc(
                  transactionHistoryRepository: context.read<TransactionHistoryRepository>(),
                ),
              ),
            ],
            child: const RecentViews(),
          ),
        ),
      ),
    );
  }
}

class RecentViews extends StatefulWidget {
  const RecentViews({Key? key}) : super(key: key);

  @override
  State<RecentViews> createState() => _RecentViewsState();
}

bool transaction = false;

class _RecentViewsState extends State<RecentViews> {
  final ScrollController _scrollController = ScrollController();

  List<TransactionHistoryResponseTransactionList> transactionHistory = [];
  late AppLocalizations localization;
  int pageNumber = 0;
  bool _isLoading = false;
  bool _isloaded = false;
  bool _transactionHistoryHasMore = true;

  @override
  void initState() {
    super.initState();
    _isLoading = true;
    _isloaded = true;
    _scrollController.addListener(_onScroll);
    _fetchTransactionHistory();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent && _transactionHistoryHasMore && !_isLoading) {
      setState(() {
        _isLoading = true;
        pageNumber++;
      });
      _fetchTransactionHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.backgroundColor,
      height: double.infinity,
      child: Column(
        children: [
          // const BankBannerView(),
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: ClipPath(
                    clipper: BottomCircularClipper(),
                    child: CustomPaint(
                      painter: AbstractBackgroundPainter(),
                      child: const Column(
                        children: [
                          BankBannerView(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: padding,
                    top: 80,
                    right: padding,
                    bottom: 20,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(containerRadius)),
                      color: context.surfaceColor,
                    ),
                    child: buildRecentHistory(),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRecentHistory() {
    localization = AppLocalizations.of(context)!;
    return BlocListener<TransactionHistoryBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: ObjectKey(localization.loadingTransactionHistory));
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is TransactionHistroySuccessState<TransactionHistoryResponse>) {
              final transactionHistoryResponse = state.data;
              final list = transactionHistoryResponse?.details?.transactionList ?? [];
              setState(() {
                transactionHistory.addAll(list);
                _transactionHistoryHasMore = (transactionHistoryResponse?.details?.lastPage ?? 0) > pageNumber;
                _isLoading = false;
              });
            }
            break;
          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            if (state.exception != null) {
              ErrorHandler.handleError(state.exception!); // Handle error properly
            }
            break;
          default:
            LoadingDialog.hide(context);
        }
      },
      child: listView(),
    );
  }

  void _fetchTransactionHistory() async {
    String? mPin = await SharedPreferenceManager.getMpin();
    DateTime thirtyDaysAgo = DateTime.now().subtract(Duration(days: 30));
    context.read<TransactionHistoryBloc>().add(
          FetchTransactionHistoryDetailEvent(
            page_no: pageNumber,
            from_date: DateTimeUtility.getFormatedDate(thirtyDaysAgo, DateTimeUtility.FORMAT_1),
            to_date: DateTimeUtility.getFormatedDate(DateTime.now(), DateTimeUtility.FORMAT_1),
            mPin: mPin,
          ),
        );
  }

  Widget listView() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 20, bottom: 20),
      child: (transactionHistory.isNotEmpty)
          ? ListView.builder(
              controller: _scrollController,
              itemCount: transactionHistory.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                    onTap: () {
                      showRecentTransactionDetailView(transactionHistory[index]);
                    },
                    child: RecentItemView(
                      transactionDetails: transactionHistory[index],
                    ));
              })
          : const NoDataFoundView(),
    );
  }

  void showRecentTransactionDetailView(TransactionHistoryResponseTransactionList transactionDetails) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return RecentDetailView(
          transactionDetails: transactionDetails,
          onSelectBoardingPDF: (transactionDetail, {bool? isTicketStatus}) {
            if (transactionDetail.airlinesPdfUrl != null) {
              navigateToPage(
                  context,
                  FilePdfView(
                    url: transactionDetail.airlinesPdfUrl ?? "",
                    fileName: transactionDetail.service ?? "",
                  ));
            } else if (isTicketStatus == true) {
              navigateToPage(
                  context,
                  FileViewer(
                    transactionId: transactionDetail.transactionIdentifier ?? "",
                    uniqueIdentifier: transactionDetail.uniqueIdentifier,
                    isticketStatusEnabled: transactionDetail.ticketStatus,
                    fileName: transactionDetail.service,
                  ));
            } else {
              navigateToPage(
                  context,
                  FileViewer(
                    transactionId: transactionDetail.transactionIdentifier ?? "",
                    fileName: transactionDetail.service,
                  ));
            }
          },
        );
      },
    );
  }
}
