import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationState.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/Repository/NotificatioRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationInboxView/NotificatioinInboxDetail.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationInboxView/NotificationInboxResponse.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationInboxView/NotificationInboxItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class NotificationInboxView extends StatefulWidget {
  const NotificationInboxView({super.key});

  @override
  State<NotificationInboxView> createState() => _NotificationInboxViewState();
}

class _NotificationInboxViewState extends State<NotificationInboxView> {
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
                  bloc.add(FetechNotificationInbox());
                  return bloc;
                })
              ],
              child:  NotificationInboxViews(),
            )
        ),
      ),
    );
  }
}
class NotificationInboxViews extends StatefulWidget {
  const NotificationInboxViews({super.key});

  @override
  State<NotificationInboxViews> createState() => _NotificationInboxViewsState();
}

class _NotificationInboxViewsState extends State<NotificationInboxViews> {
  List<NotificatioinInboxDetail> inboxDetailList = [];

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            if (state is NotificationInboxApiSuccessState<NotificationInboxResponse>) {
              LoadingDialog.hide(context);
              setState(() {
                if(state.data != null){
                  inboxDetailList = state.data?.detail ?? [];
                }
              });
            }
            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: inboxView(),
    );
  }

  Widget inboxView() {
    return Container(
      color: Palette.white,
      child: (inboxDetailList.isNotEmpty) ? ListView.builder(
          shrinkWrap: true,
          itemCount: inboxDetailList.length,
          itemBuilder: (BuildContext context, int index) {
            return NotificationInboxItemView(inboxDetails: inboxDetailList[index],);
          }) : const NoDataFoundView(),
    );
  }
}

