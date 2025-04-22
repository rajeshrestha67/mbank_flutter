import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/widget/loanView.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/widget/productView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationState.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/Repository/NotificatioRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewResponse.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationInboxView/NotificationInboxView.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationNoticeView/NotificationNoticeView.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<NotificationRepository>(create: (context) => NotificationRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<NotificationBloc>(create: (context) {
                  final bloc = NotificationBloc(notificationRepository: context.read<NotificationRepository>());
                  bloc.add(FetechNotificationDetails());
                  bloc.add(FetechNotificatonSeenStatus(
                      timestamp: DateTimeUtility.getFormatedDate(DateTime.now(), DateTimeUtility.FORMAT_5)));
                  return bloc;
                })
              ],
              child:  NotificationViews(),
            )
        ),
      ),
    );
  }
}
class NotificationViews extends StatefulWidget {
  const NotificationViews({super.key});

  @override
  State<NotificationViews> createState() => _NotificationViewsState();
}

class _NotificationViewsState extends State<NotificationViews> {
  late AppLocalizations localizations;
  NotificationViewResponse? notificationResponse;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Notification"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: getTabBarInfo(),
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget getTabBarInfo() {
    localizations = AppLocalizations.of(context)!;
    return BlocConsumer<NotificationBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is NotificaitonSeenStatusApiSuccessState<DefaultResponse>){
              print("Notification Seen");
          }
          if (state is NotificationDetailsApiSuccessState<NotificationViewResponse>) {
            setState(() {
              notificationResponse = state.data;
            });
          }else{
            LoadingDialog.hide(context);
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!);
          }
        }
      },
      builder: (context, state) {
        if (notificationResponse != null) {
          final res = notificationResponse?.details?.where((e) => e.coopDetailType == "Notice");
          if (res != null && res.isNotEmpty) {
            return DefaultTabController(
              length: 2,
              child: tabBarView(true),
            );
          } else {
            return DefaultTabController(
              length: 1,
              child: tabBarView(false),
            );
          }
        }
        return Container(); // or loading widget if initial
      },
    );
  }
  Widget tabBarView(bool isNoticeHidden) {
    return Column(
      children: [
        TabBar(
          tabs: isNoticeHidden
              ? const [Tab(text: "Inbox"), Tab(text: "Notice")]
              : const [Tab(text: "Inbox")],
        ),
        const SizedBox(height: extraSmallPadding),
        Expanded(
          child: TabBarView(
            children: isNoticeHidden
                ? const[NotificationInboxView(), NotificationNoticeView()]
                : const [NotificationInboxView()],
          ),
        ),
      ],
    );
  }
}
