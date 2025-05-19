import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/CableCarPaymentView.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/CableCarTravellersView.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarDetails.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponse.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponseData.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponseDataValues.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarBloc.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarState.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/Repository/CableCarRepository.dart';

class CableCarView extends StatefulWidget {
  final Services services;
  const CableCarView({super.key, required this.services});

  @override
  State<CableCarView> createState() => _CableCarViewState();
}

class _CableCarViewState extends State<CableCarView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<CableCarRepository>(create: (context) => CableCarRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<CableCarBloc>(create: (context) {
                  final bloc = CableCarBloc(cableCarRepository: context.read<CableCarRepository>());
                  bloc.add(FetechCableCarDetailEvent(serviceIdentifier: widget.services.uniqueIdentifier ?? ""));
                  return bloc;
                })
              ],
              child:  CableCarViews(services: widget.services,),
            )
        ),
      ),
    );
  }
}


class CableCarViews extends StatefulWidget {
  final Services services;
  const CableCarViews({super.key, required this.services});

  @override
  State<CableCarViews> createState() => _CableCarViewsState();
}

class _CableCarViewsState extends State<CableCarViews> {
  final formKey = GlobalKey<FormState>();

  CableCarDetails? cableCarDetails;
  List<CableCarResponseData>  cableCarResponseData = [];
  String? numberOfTraveller;
  String type = "One Way";

  @override
  Widget build(BuildContext context) {
    return BlocListener<CableCarBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            if (state is CableCarDetailsApiSuccessState<CableCarResponse>) {
              LoadingDialog.hide(context);
              setState(() {
                if(state.data != null){
                  numberOfTraveller = "";
                  cableCarDetails = state.data?.details;
                  if (state.data?.details != null) {
                    final filteredTravellers = state.data?.details?.responseData?.where((item) {
                      final key = (item.key ?? "").replaceAll(" ", "");
                      return key == type.replaceAll(" ", "");
                    }).toList();
                    cableCarResponseData = filteredTravellers ?? [];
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
      child: inboxView(),
    );
  }
  Widget inboxView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.services.service),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: DefaultTabController(
                  length: 2,
                    child: tabBarView()),
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget tabBarView() {
    return Column(
      children: [
        Container(
          padding:  EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: TabBar(
            onTap: (index){
              if (index == 0){
                type = "One Way";
                getTravellersDetails();
              }else{
                type = "Two Way";
                getTravellersDetails();
              }
            },
            indicator: BoxDecoration(
              color: Palette.primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(12.0)),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerHeight: 0,
            tabs: const [
              Tab(text: "ONE WAY",height: 35,),
              Tab(text: "TWO WAY", height: 35,),
            ],
          ),
        ),
        const SizedBox(height: 8.0),
        Expanded(
          child: fieldView(),
        ),
      ],
    );
  }

  Widget fieldView() {
    return Form(
      key: formKey,
      child: Column(children: [
        SizedBox(height: smallPadding,),
        GestureDetector(
          onTap: showBoardingSelectorView,
          child:
          AppSpinner(title: (numberOfTraveller?.isEmpty ?? true) ? "No. of travellers" : numberOfTraveller ?? ""),
        ),
        SizedBox(height: smallPadding,),
        proceedAction(),
      ]),
    );
  }

  void showBoardingSelectorView() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return CableCarTravellersView(
          cableTravellersList: (cableCarResponseData)
              .expand<CableCarResponseDataValues>((e) => e.values ?? [])
              .toList(), didTapOnApply: (didTap) {
            setState(() {
              if (didTap == true) {
                int totalPassengers = cableCarResponseData
                    .expand<CableCarResponseDataValues>((e) => e.values ?? [])
                    .where((e) => (e.count ?? 0) > 0)
                    .fold(0, (sum, e) => sum + (e.count ?? 0));
                if (totalPassengers > 0) {
                  numberOfTraveller = "${totalPassengers.toString()} Travellers";
                } else {
                  numberOfTraveller = "";
                }
              }
            });
          },
        );
      },
    );
  }
  void getTravellersDetails() {
    context.read<CableCarBloc>().add(FetechCableCarDetailEvent(serviceIdentifier: widget.services.uniqueIdentifier ?? ""));
  }

  Widget proceedAction() {
    return AppButton(
      text: context.localizations.proceed,
      buttonStyle: ButtonStyleEnum.filled,
      onPressed: () {
        navigateToPage(context, CableCarPaymentView(services: widget.services, cableTravellersList: (cableCarResponseData)
            .expand<CableCarResponseDataValues>((e) => e.values ?? [])
            .where((e) => (e.count ?? 0) > 0)
            .toList(), isOneWay: type, searchId: cableCarDetails?.searchId ?? "",));
      },
    );
  }
}
