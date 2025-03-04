import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/ui/beneficiary/AddBeneficiaryView.dart';
import 'package:mbank_app_flutter/ui/beneficiary/bloc/BeneficiaryState.dart';
import 'package:mbank_app_flutter/ui/beneficiary/widget/BeneficiaryListItem.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

import '../../configs/Palette.dart';
import '../../network/ErrorHandler.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../../support/utils/extensions/AppLog.dart';
import 'bloc/BeneficiaryBloc.dart';
import 'bloc/BeneficiaryEvent.dart';

const String tag = "SelectBeneficiaryView";

class SelectBeneficiaryView extends StatefulWidget {
  final Function(BeneficiaryDetails) beneficiaryCallback;

  const SelectBeneficiaryView({
    Key? key,
    required this.beneficiaryCallback,
  }) : super(key: key);

  @override
  State<SelectBeneficiaryView> createState() => _SelectBeneficiaryViewState();
}

class _SelectBeneficiaryViewState extends State<SelectBeneficiaryView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BeneficiaryRepository>(create: (context) => BeneficiaryRepository()),
      ],
      child: MultiBlocProvider(
          providers: [
            BlocProvider<BeneficiaryBloc>(
                create: (context) => BeneficiaryBloc(
                      beneficiaryRepository: context.read<BeneficiaryRepository>(),
                    )..add(BeneficiaryFetchEvent())),
          ],
          child: BeneficiaryPage(
            beneficiaryCallback: widget.beneficiaryCallback,
          )),
    );
  }
}

class BeneficiaryPage extends StatefulWidget {
  final Function(BeneficiaryDetails) beneficiaryCallback;

  const BeneficiaryPage({
    Key? key,
    required this.beneficiaryCallback,
  }) : super(key: key);

  @override
  State<BeneficiaryPage> createState() => _BeneficiaryPageState();
}

class _BeneficiaryPageState extends State<BeneficiaryPage> {
  bool showBeneficiaryView = true;
  bool addBeneficiaryView = false;
  bool addFloatingActionButton = true;

  final TextEditingController searchTextController = TextEditingController();

  List<BeneficiaryDetails> beneficiaryDetailsList=[];
  late BeneficiaryDetails selectedBeneficiary;
  late AppLocalizations localizations;

  @override
  void initState() {
    super.initState();
  }



  onAddBeneficiary(List<BeneficiaryDetails> data) {
    setState(() {
      beneficiaryDetailsList.clear();
      beneficiaryDetailsList.addAll(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
        floatingActionButton: floatingActionView(),
        body: SafeArea(
          child: Container(
              color: Palette.getBackgroundColorWithOpacity(),
              child: SingleChildScrollView(
                child: BlocListener<BeneficiaryBloc, GlobalApiResponseState>(
                  listener: (context, state) {
                    if (state.status case GlobalApiStatus.loading) {
                      LoadingDialog.show(context, key: UniqueKey());
                    } else if (state.status case GlobalApiStatus.completed) {
                      LoadingDialog.hide(context);
                      //fetch beneficiary success
                      if (state is BeneficiaryFetchSuccessState) {
                        // BeneficiaryResponse beneficiaryResponse = state.data;
                        setState(() {
                          beneficiaryDetailsList = state.data ?? [];
                        });
                      }

                      // delete beneficiary success
                      else if (state is BeneficiaryDeleteSuccessState) {
                        Toastutils.showToast(localizations.beneficiaryDeleted);
                        setState(() {
                          beneficiaryDetailsList =state.data ?? [];
                        });
                      }

                      // search beneficiary success
                      else if (state is BeneficiarySearchState) {
                        setState(() {
                          beneficiaryDetailsList = state.data ?? [];
                        });
                      }
                    } else if (state.status case GlobalApiStatus.error) {
                      LoadingDialog.hide(context);
                      ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                    } else {
                      LoadingDialog.hide(context);
                    }
                  },
                  child: beneficiaryMainView(),
                ),
              )),
        ));
  }

  Widget floatingActionView() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => AddBeneficiaryView(
                  addedBeneficiaryDetail: onAddBeneficiary,
                  edit: false,
                )));
      },
      foregroundColor: Palette.white,
      child: const Icon(
        Icons.add,
      ),
    );
  }

  Widget searchView() {
    return SizedBox(
      height: 40,
      child: TextField(
          controller: searchTextController,
          onChanged: (value) {
            filterBeneficiaryList(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            prefixIcon: const Icon(Icons.search),
            hintText: localizations.search,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.all(0.0),
          )),
    );
  }

  void filterBeneficiaryList(value) {
    context.read<BeneficiaryBloc>().add(BeneficiaryListSearch(searchText: value));
  }

  Widget beneficiaryMainView() {
    return Stack(children: [
      CurvedToolBar(titleName: localizations.selectBeneficiary),
      Padding(
        padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding, top: curvedToolbarBottomMargin),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Card(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(halfMargin))),
            child: Column(
              children: [
                searchView(),
                Expanded(child: beneficiaryList()),
              ],
            ),
          ),
        ),
      ),
    ]);
  }

  Widget beneficiaryList() {
    return ListView.builder(
        itemCount: beneficiaryDetailsList.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            child: BeneficiaryListItemView(
              beneficiaryItem: beneficiaryDetailsList[index],
              beneficiaryEvent: onBeneficiaryEventSelected,
            ),
            onTap: () {
              setState(() {
                selectedBeneficiary = beneficiaryDetailsList[index];
                widget.beneficiaryCallback(selectedBeneficiary);
                //finish the view
                Navigator.of(context).pop();
              });
            },
          );
        });
  }

  void onBeneficiaryEventSelected(String event, BeneficiaryDetails beneficiaryItem) {
    if (event == "edit") {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => AddBeneficiaryView(
            addedBeneficiaryDetail: onAddBeneficiary,
            edit: true,
            editBeneficiaryItem: beneficiaryItem,
          ),
        ),
      );
    } else if (event == "delete") {
      if (beneficiaryItem.id != null) {
        DialogManager.showWarningDialog(
            title: AppLocalizations.of(context)!.deleteBeneficiaryTitle,
            description: Strings.deleteBeneficaryWarning,
            callback: () {
              AppLog.i(tag, "deleting beneficiary");
              context.read<BeneficiaryBloc>().add(DeleteBeneficiary(beneficiaryItem.id!));
              DialogManager.closeDialog();
            });
      }
    }
  }
}
