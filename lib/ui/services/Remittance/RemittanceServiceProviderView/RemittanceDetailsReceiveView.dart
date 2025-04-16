import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServiceProviderResponse.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServices.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceReceiveRemitView/RemittanceReceiveRemitView.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceServiceProviderView/RemittanceServiceProviderItemViews.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceBloc.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceState.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/Repository/RemittanceRepository.dart';

class RemittanceServiceProviderView extends StatefulWidget {
  const RemittanceServiceProviderView({super.key});

  @override
  State<RemittanceServiceProviderView> createState() => _RemittanceServiceProviderViewState();
}

class _RemittanceServiceProviderViewState extends State<RemittanceServiceProviderView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<RemittanceRepository>(create: (context) => RemittanceRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<RemittanceBloc>(
                  create: (context) => RemittanceBloc(
                    remittanceRepository: context.read<RemittanceRepository>(),
                  )..add(FetechRemittanceServiceProvider()),
                )
              ],
              child: const RemittanceServiceProviderViews(),
            )),
      ),
    );
  }
}
class RemittanceServiceProviderViews extends StatefulWidget {
  const RemittanceServiceProviderViews({super.key});

  @override
  State<RemittanceServiceProviderViews> createState() => _RemittanceServiceProviderViewsState();
}

class _RemittanceServiceProviderViewsState extends State<RemittanceServiceProviderViews> {
  TextEditingController Controller = TextEditingController();

  late AppLocalizations localizations;
  final formKey = GlobalKey<FormState>();

  List<RemittanceServices> serviceList = [];

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Stack(
      children: [
        CurvedToolBar(titleName: "Remittance Receive"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Container(
              height: MediaQuery.of(context).size.height,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: getServices(),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget getServices(){
    return BlocListener<RemittanceBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is RemittanceServiceProviderApiSuccessState<RemittanceServiceProviderResponse>) {
            final serviceDetails = state.data?.details?.where((e) => e.uniqueIdentifier == "remittance");
            setState(() {
              if (serviceDetails != null) {
                for (var data in serviceDetails) {
                  serviceList.addAll(data.services ?? []);
                }
              }
            });
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: remittanceServices(),
    );
  }
  Widget remittanceServices() {
    return GridView.builder(
      shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(), // Prevents inner scrolling
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
        childAspectRatio: 2.0/2.5 // Width/Height ratio
      ),
      itemCount: serviceList.length,
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          onTap: () {
            navigateToPage(context, RemittanceReceiveRemitView(remitServices: serviceList[index],));
          },
          child: RemittanceServiceProviderItemViews(serviceDetails: serviceList[index],),
        );
      },
    );
  }
}

