import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/Respository/TransactionHistoryRepository.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryBloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryState.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FilePdfView.dart';
import 'package:mbank_app_flutter/ui/fileViewer/FileViewer.dart';
import 'package:mbank_app_flutter/ui/widgets/CustomFormField.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/buildRowDetail.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../support/utils/SharedPreferenceManager.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TransactionHistoryView extends StatelessWidget {
  const TransactionHistoryView({super.key});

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
                    transactionHistoryRepository:
                    context.read<TransactionHistoryRepository>(),
                  ),
                ),
              ],
              child: TransactionHistoryViewPage(
                key: GlobalKey(),
              ),
            ),
          ),
      )
    );
  }
}

class TransactionHistoryViewPage extends StatefulWidget {
  const TransactionHistoryViewPage({super.key});

  @override
  State<TransactionHistoryViewPage> createState() =>
      _TransactionHistoryViewPageState();
}

class _TransactionHistoryViewPageState
    extends State<TransactionHistoryViewPage> {
  int pageNumber = 0;
  List<TransactionHistoryResponseTransactionList> transactionHistory = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  bool _isloaded = false;
  bool _transactionHistoryHasMore = true;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  FocusNode fromDateFocusNode = FocusNode();
  FocusNode toDataFocusNode = FocusNode();

  final Map<int, bool> _expandedStates = {};

  late AppLocalizations localization;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {

    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent &&
        _transactionHistoryHasMore && !_isLoading) {
      setState(() {
        _isLoading = true;
        pageNumber++;
      });

      _fetchTransactionHistory();
    }
  }

  @override

  Widget build(BuildContext context) {
    localization = AppLocalizations.of(context)!;
    return Stack(
      children: [
        CurvedToolBar(titleName: localization.transactionHistory),
        Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Card(
                color: Palette.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(extraSmallPadding),
                  child: Column(children: [
                    inputForm(),
                    Expanded(child: _buildTransactionHistory()),
                  ]),
                ),
              ),
            ))
      ],
    );
  }
  Widget _buildTransactionHistory() {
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
      child: showTransactionHistory(),
    );
  }
  Future<void> _selectFromDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        fromDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _selectToDate() async {
    DateTime? initialDate = DateTime.now();
    DateTime? firstDate = DateTime.now();


    if (fromDateController.text.isNotEmpty) {
      DateTime? startDate =
      DateFormat('yyyy-MM-dd').parse(fromDateController.text);
      initialDate = startDate;
      firstDate = startDate;
    }

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        toDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Widget inputForm() {
    localization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(extraSmallPadding),
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(smallPadding),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomFormField(
                    controller: fromDateController,
                    labelText: 'From Date',
                    prefixIcon: Icons.date_range_rounded,
                    focusNode: fromDateFocusNode,
                    readOnly: true,
                    onTap: _selectFromDate,
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: CustomFormField(
                    controller: toDateController,
                    labelText: 'To Date',
                    prefixIcon: Icons.date_range_rounded,
                    focusNode: toDataFocusNode,
                    onTap: _selectToDate,
                    readOnly: true,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 200),
            GestureDetector(
              onTap: () async {
                // Reset page number, history, and set loading to true
                setState(() {
                  pageNumber = 0;
                  transactionHistory.clear();
                  _isLoading = true;
                  _isloaded = true;
                });


                _fetchTransactionHistory();
              },
              child: CustomButton(
                titleName: localization.submit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _fetchTransactionHistory() async {
    String? mPin = await SharedPreferenceManager.getMpin();
    context.read<TransactionHistoryBloc>().add(
      FetchTransactionHistoryDetailEvent(
        page_no: pageNumber,
        from_date: fromDateController.text,
        to_date: toDateController.text,
        mPin: mPin,
      ),
    );
  }

  Widget showTransactionHistory() {
    localization = AppLocalizations.of(context)!;
    if (_isloaded && transactionHistory.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(padding),
        child: Center(
            child: Text(localization.noTransactionHistory)),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount:
      transactionHistory.length,
      itemBuilder: (context, index) {
        if (index == transactionHistory.length) {

          return const Padding(
            padding: EdgeInsets.all(padding),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        var isExpanded = _expandedStates[index] ?? false;
        final transactionList = transactionHistory[index];
        return GestureDetector(
          onTap: () => setState(
                () {
              _expandedStates[index] = !isExpanded;
            },
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.all(halfPadding),
            padding: const EdgeInsets.all(padding),
            decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: [
                  BoxShadow(
                    spreadRadius: 0,
                    color: Theme.of(context).shadowColor,
                    blurRadius: 3,
                  )
                ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    transactionList.iconUrl != null
                        ? ImageManager().loadNetworkImage(transactionList.iconUrl, 30.0, 30.0)
                        : const SizedBox.shrink(),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(transactionList.service ?? "", style: regularTextStyle(Theme.of(context).textTheme.bodyMedium!.color!,
                            true),),
                        Text(transactionList.date ?? ""),
                      ],
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: isExpanded
                      ? expandedView(transactionList)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget expandedView(
      TransactionHistoryResponseTransactionList transactionList) {
    localization = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BuildRowDetail(
            label1: localization.transactionIdentifier,
            value1: transactionList.transactionIdentifier ?? "",
            label2: localization.amount,
            value2: "${localization.npr} ${transactionList.amount.toString()}",
          ),
          BuildRowDetail(
            label1: localization.service,
            value1: transactionList.service ?? "",
            label2: "${localization.service} to",
            value2: transactionList.serviceTo ?? "",
          ),
          SizedBox(height: smallPadding,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Status",style: smallTextStyle(Palette.textColor)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(transactionList.status ?? "",style: regularTextStyle(Palette.textColor,true))),
              SizedBox(width: smallPadding,),
              GestureDetector(
                onTap: (){
                  if (transactionList.airlinesPdfUrl != null) {
                    navigateToPage(
                        context,
                        FilePdfView(
                          url: transactionList.airlinesPdfUrl ?? "",
                          fileName: transactionList.service ?? "",
                        ));
                  } else {
                    navigateToPage(
                        context,
                        FileViewer(
                          transactionId: transactionList.transactionIdentifier ?? "",
                          fileName: transactionList.service,
                        ));
                  }
                },
                child: Image.asset(
                  "assets/icons/ic_pdf.png",
                  height: 30,
                  width: 30,
                ),
              ),
            ],
          ),
          SizedBox(height: halfPadding,),
          (transactionList.ticketStatus == true) ?
          GestureDetector(
            onTap: (){
              navigateToPage(
                  context,
                  FileViewer(transactionId: transactionList.transactionIdentifier ?? "",
                    uniqueIdentifier: transactionList.uniqueIdentifier,
                    isticketStatusEnabled: transactionList.ticketStatus,
                    fileName: transactionList.service,
                  ));
            },
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 140,
                decoration: BoxDecoration(
                  // color: Palette.black,
                  border: Border.all(
                      color: Palette.black,
                      width: 1
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: EdgeInsets.all(extraSmallPadding),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/icons/ic_pdf.png",
                        height: 30,
                        width: 30,
                      ),
                      const Text(
                        Strings.downloadPdfTicket,
                        style:
                        TextStyle(fontWeight: FontWeight.w500, fontSize: smallTextSize),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ) : SizedBox.shrink(),
        ],
      ),
    );
  }
}
