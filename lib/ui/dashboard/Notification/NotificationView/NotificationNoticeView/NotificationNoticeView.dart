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
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewDetails.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewResponse.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationNoticeView/NotificationNoticeItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class NotificationNoticeView extends StatefulWidget {
  const NotificationNoticeView({super.key});

  @override
  State<NotificationNoticeView> createState() => _NotificationNoticeViewState();
}

class _NotificationNoticeViewState extends State<NotificationNoticeView> {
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
                  return bloc;
                })
              ],
              child:  const NotificationNoticeViews(),
            )
        ),
      ),
    );
  }
}
class NotificationNoticeViews extends StatefulWidget {
  const NotificationNoticeViews({super.key});

  @override
  State<NotificationNoticeViews> createState() => _NotificationNoticeViewsState();
}

class _NotificationNoticeViewsState extends State<NotificationNoticeViews> {
  List<NotificationViewDetails> noticeDetailList = [];

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is NotificationDetailsApiSuccessState<NotificationViewResponse>) {
              setState(() {
                if(state.data != null) {
                  final res = state.data?.details?.where((e) => e.coopDetailType == "Notice");
                  if (res != null && res.isNotEmpty) {
                    noticeDetailList = res.toList() ?? [];
                  }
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
      child: noticeView(),
    );
  }

  Widget noticeView() {
    return Container(
      color: Palette.white,
      child: (noticeDetailList.isNotEmpty) ? ListView.builder(
          shrinkWrap: true,
          itemCount: noticeDetailList.length,
          itemBuilder: (BuildContext context, int index) {
            return NotificationNoticeItemView(noticeDetails: noticeDetailList[index],);
          }) : const NoDataFoundView(),
    );
  }
}

