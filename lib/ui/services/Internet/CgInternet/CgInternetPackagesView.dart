import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Internet/CgInternet/CgInternetPackagesItemView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetBloc.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesDetailPlanList.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesResponse.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class CgInternetPackagesView extends StatelessWidget {
  final String userId;
  final Function(CgInternetPackagesDetailPlanList,String) didClickedOnPackages;
  const CgInternetPackagesView({super.key, required this.userId,required this.didClickedOnPackages});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<InternetRepository>(
              create: (context) => InternetRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<InternetBloc>(
                create: (context) => InternetBloc(
                  internetRepository: context.read<InternetRepository>(),
                )..add(FetchCgNetPackagesEvent(userId: userId)),
              ),
            ],
            child:  CgInternetPackagesViews(didClickedOnPackages: didClickedOnPackages,),
          ),
        ),
      ),
    );
  }
}
class CgInternetPackagesViews extends StatefulWidget {
  final Function(CgInternetPackagesDetailPlanList, String) didClickedOnPackages;
  const CgInternetPackagesViews({super.key, required this.didClickedOnPackages});

  @override
  State<CgInternetPackagesViews> createState() => _CgInternetPackagesViewsState();
}

class _CgInternetPackagesViewsState extends State<CgInternetPackagesViews> {
  final TextEditingController searchTextController = TextEditingController();
  List<CgInternetPackagesDetailPlanList> packageList = [];
  List<CgInternetPackagesDetailPlanList> searchPackageList = [];
  late String? requestId;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Select Package"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Card(
              color: Palette.white,
              child: packagesListView(),
            ),
          ),
        )
      ],
    );
  }
  Widget packagesListView() {
    return BlocListener<InternetBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is InternetGeneralPackagesSuccessState<CgInternetPackagesResponse>) {
            LoadingDialog.hide(context);
            final resp = state.data;
            final response = resp?.details?.planList ?? [];
            setState(() {
              requestId = resp?.details?.requestId ?? "";
              packageList = response;
              searchPackageList = packageList;
            });
                    }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: loadPackagesList(),
    );
  }
  Widget loadPackagesList() {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          searchWidget(),
          Expanded(child: listView())
        ],
      ),
    );
    // return bankListView(bankList);
  }
  Widget searchWidget() {
    return SizedBox(
      height: 40,
      child: TextField(
          controller: searchTextController,
          onChanged: (value) {
            filterBankList(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            prefixIcon: const Icon(Icons.search),
            hintText: context.localizations.search,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.all(0.0),
          )),
    );
  }
  Widget listView() {
    return (searchPackageList.isNotEmpty)
        ? ListView.builder(
      itemCount: searchPackageList.length,
      itemBuilder: (context, index) {
        return InkWell(
          child: CgInternetPackagesItemView(packageDetail: searchPackageList[index],),
          onTap: () {
            widget.didClickedOnPackages (searchPackageList[index], requestId ?? "");
            Navigator.pop(context);
          },
        );
      },
    )
        : const NoDataFoundView();
  }
  void filterBankList(String query) {
    setState(() {
      if (query.isEmpty) {
        searchPackageList = packageList;
      } else {
        searchPackageList = packageList.where((e) => (e.planName ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}
