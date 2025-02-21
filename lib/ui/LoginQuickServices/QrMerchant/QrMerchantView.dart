import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/Repository/QrMerchantRepository.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBloc.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBlocEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventBloc/eventBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/more_category_list.dart';

class Qrmerchantview extends StatefulWidget {
  const Qrmerchantview({super.key});

  @override
  State<Qrmerchantview> createState() => _QrmerchantviewState();
}

class _QrmerchantviewState extends State<Qrmerchantview> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<QrMerchantRepository>(
              create: (context) => QrMerchantRepository()
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<QrMerchantBloc>(
              create: (context) => QrMerchantBloc(
                qrMerchantRepository: context.read<QrMerchantRepository>(),
              ),
            ),
          ],
          child: const QrMerchantViews(),
        )
    );
  }
}
class QrMerchantViews extends StatefulWidget {
  const QrMerchantViews({super.key});

  @override
  State<QrMerchantViews> createState() => _QrMerchantViewsState();
}

class _QrMerchantViewsState extends State<QrMerchantViews> {
  List<QrMerchantListDetails> qrMerhchantList = [];
  final ScrollController _scrollController = ScrollController();
  int pageNumber = 1;
  bool _isLoading = false;
  bool _hasMoreData = true;

  @override

  void initState() {
    super.initState();
    _fetchQrMerchant();
    _scrollController.addListener(_scrollListener);
  }
  void _scrollListener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent &&
        !_isLoading &&
        _hasMoreData) {
      _fetchQrMerchant();
    }
  }

  void _fetchQrMerchant() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    context.read<QrMerchantBloc>().add(
      FetchAllQrMerchantDetailsEvent(
        page: pageNumber,
        merchant: "",
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Theme.of(context).colorScheme.primaryContainer.withOpacity(.5),
          child: Column(
            children: [
              AppToolbarView(titleName: 'Qr Merchant'),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(extraSmallPadding),
                  child: BlocListener<QrMerchantBloc, ApiResponseState>(
                    listener: (context, state) {
                      if (state.status == Status.loading) {
                      } else if (state.status == Status.completed) {
                        final qrMerchantResponse = state.data as QrMerchantListResponse;
                        setState(() {
                          qrMerhchantList.addAll(qrMerchantResponse.details ?? []);
                          _isLoading = false;
                          pageNumber++;
        
                          if (qrMerchantResponse.details == null || qrMerchantResponse.details!.isEmpty) {
                            _hasMoreData = false;
                          }
                        });
                      } else if (state.status == Status.error) {
                      }
                    },
                    child: merchantView(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget merchantView(){
    final primaryColor = Theme.of(context).colorScheme.primary;
    final backgroundColor = Theme.of(context).colorScheme.background;
    final subBackgroundColor = Theme.of(context).colorScheme.onBackground;
    final shadowColor = Theme.of(context).shadowColor;
    
    return ListView.builder(
      controller: _scrollController,
        itemCount: qrMerhchantList.length + 1,
        itemBuilder: (content, index){
          if (index == qrMerhchantList.length) {
            return _isLoading
                ? Center(child: CircularProgressIndicator())
                : (_hasMoreData ? SizedBox.shrink() : Center(child: Text("No more data")));
          }
          return Container(
            margin: const EdgeInsets.only(
                left: halfMargin, right: halfMargin, bottom: halfMargin),
            padding: const EdgeInsets.all(padding),
            decoration: BoxDecoration(
                color: subBackgroundColor,
                borderRadius: BorderRadius.circular(20.0),
                boxShadow: [
                  BoxShadow(
                      blurRadius: 3, spreadRadius: 2, color: shadowColor)
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  qrMerhchantList[index].merchantName ?? "",
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 15),
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  children: [
                    const SizedBox(
                      height: 20,
                      width: 20,
                      child: Icon(
                        Icons.pin_drop_outlined,
                      ),
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Text(qrMerhchantList[index].address ?? "",)
                  ],
                ),
              ],
            ),
          );
        }
    );
  }
}
