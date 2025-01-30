import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/LoginQuickServices/QrMerchantRepository.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBloc.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBlocEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventBloc/eventBloc.dart';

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
              )..add(FetchAllQrMerchantLists()),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(.5),
        child: Column(
          children: [
            AppToolbarView(titleName: 'Qr Merchant'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: BlocBuilder<QrMerchantBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return merchantView(state.data);
                    } else if (state.status == Status.error) {
                      return Text("Oops! ${state.message}");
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
  
  Widget merchantView(QrMerchantListResponse qrMerchantListResponse){
    final primaryColor = Theme.of(context).colorScheme.primary;
    final backgroundColor = Theme.of(context).colorScheme.background;
    final subBackgroundColor = Theme.of(context).colorScheme.onBackground;
    final shadowColor = Theme.of(context).shadowColor;
    
    return ListView.builder(
        itemCount: qrMerchantListResponse.details?.length,
        itemBuilder: (content, index){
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
                  qrMerchantListResponse.details?[index].merchantName ?? "",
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
                    Text(qrMerchantListResponse.details?[index].address ?? "",)
                  ],
                ),
              ],
            ),
          );
        }
    );
  }
}
