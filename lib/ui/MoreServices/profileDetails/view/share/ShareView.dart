import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/bloc/share_bloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/bloc/share_event.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareDetails.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/repository/ShareRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

import '../../../../../network/apiResponse/AccountResponse.dart';

class ShareView extends StatefulWidget {
  const ShareView({super.key});

  @override
  State<ShareView> createState() => _ShareViewState();
}

class _ShareViewState extends State<ShareView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
              RepositoryProvider<ShareRepository>(create: (context) => ShareRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>()) /*..add(FetchCustomerDetailFromDBEvent())*/),
                BlocProvider<ShareBloc>(create: (context) => ShareBloc(repository: context.read<ShareRepository>())),
              ],
              child: SharePage(),
            )),
      ),
    );
  }
}

class SharePage extends StatefulWidget {
  const SharePage({super.key});

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  CustomerDetails? customerDetails;

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: const ObjectKey(""));
        } else if (state.status == GlobalApiStatus.completed) {
          setState(() {
            customerDetails = state.data;
            var accountList = customerDetails?.accountDetail ?? [];
            for (var accountDetails in accountList) {
              if (accountDetails.primary == "true") {
                context.read<ShareBloc>().add(FetchShareDetailEvent(accountNumber: accountDetails.accountNumber ?? ""));
                break;
              }
            }
          });
        } else if (state.status == GlobalApiStatus.error) {
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
        }
      },
      child: shareListView(),
    );
  }

  Widget shareListView() {
    return BlocBuilder<ShareBloc, GlobalApiResponseState>(
      builder: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          return Container();
        } else if (state.status == GlobalApiStatus.completed) {
          List<ShareDetails> shareDetailList = state.data ?? [];
          return loadList(shareDetailList);
        } else /*if (state.status == GlobalApiStatus.error) */ {
          //ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
          return const NoDataFoundView();
        }
      },
    );
  }

  Widget loadList(List<ShareDetails> shareDetailList) {
    return (shareDetailList.isNotEmpty)
        ? ListView.builder(
            itemCount: shareDetailList.length,
            itemBuilder: (context, index) {
              return shareItem(shareDetailList[index]);
            },
          )
        : const NoDataFoundView();
  }

  Widget shareItem(ShareDetails shareDetail) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: context.primaryColor,
              padding: const EdgeInsets.all(halfPadding),
              child: Text(
                "Account Number : ${shareDetail.accountNumber ?? ""}",
                style: semiMediumTextStyle(Palette.whiteTextColor, true),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Creation Date :",
                        style: semiMediumTextStyle(context.regularTextColor, true),
                      ),
                      Text(
                        shareDetail.creationDateNP ?? "",
                        style: regularTextStyle(context.regularTextColor, true),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Balance :",
                        style: semiMediumTextStyle(context.regularTextColor, true),
                      ),
                      Text(
                        "NPR. ${shareDetail.balance ?? ""}",
                        style: regularTextStyle(context.regularTextColor, true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
