import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/ui/beneficiary/AddBeneficiaryView.dart';
import 'package:mbank_app_flutter/ui/beneficiary/widget/BeneficiaryListItem.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../configs/Palette.dart';
import '../../network/ErrorHandler.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../../support/utils/extensions/AppLog.dart';
import '../custom/appToolbar/AppToolbar.dart';
import 'bloc/BeneficiaryBloc.dart';
import 'bloc/BeneficiaryEvent.dart';

const String tag = "SelectBeneficiaryView";

class SelectBeneficiaryView extends StatefulWidget {
  final Function(BeneficiaryResponseDetails) beneficiaryCallback;

  const SelectBeneficiaryView({
    Key? key,
    required this.beneficiaryCallback,
  }) : super(key: key);

  @override
  State<SelectBeneficiaryView> createState() => _SelectBeneficiaryViewState();
}

class _SelectBeneficiaryViewState extends State<SelectBeneficiaryView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BeneficiaryRepository>(
            create: (context) => BeneficiaryRepository()),
      ],
      child: MultiBlocProvider(
          providers: [
            BlocProvider<GetBeneficiaryBloc>(
                create: (context) => BeneficiaryBloc(
                      beneficiaryRepository:
                          context.read<BeneficiaryRepository>(),
                    )..add(BeneficiaryRequest())),
            BlocProvider<DeleteBeneficiaryBloc>(
              create: (context) => BeneficiaryBloc(
                beneficiaryRepository: context.read<BeneficiaryRepository>(),
              ),
            ),
          ],
          child:
              BeneficiaryPage(beneficiaryCallback: widget.beneficiaryCallback)),
    );
  }
}

class BeneficiaryPage extends StatefulWidget {
  final Function(BeneficiaryResponseDetails) beneficiaryCallback;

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

  final TextEditingController nameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  late List<BeneficiaryResponseDetails> beneficiaryResponseDetailsList;
  late List<BeneficiaryResponseDetails> addBeneficiaryList;
  late BeneficiaryResponseDetails selectedBeneficiary;

  @override
  void initState() {
    super.initState();
  }

  onAddBeneficiary(List<BeneficiaryResponseDetails> data) {
    setState(() {
      beneficiaryResponseDetailsList.clear();
      beneficiaryResponseDetailsList.addAll(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: floatingActionView(),
        body: SafeArea(
          child: Container(
            color: Palette.getBackgroundColorWithOpacity(),
            child: Column(
              children: [
                AppToolbarView(titleName: AppLocalizations.of(context)!.selectBeneficiary),
                beneficiaryListView()
              ],
            ),
          ),
        ));
  }

  Widget floatingActionView() {
    return FloatingActionButton(
      onPressed: () {
        setState(() {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => AddBeneficiaryView(
                    addedBeneficiaryDetail: onAddBeneficiary,
                    edit: false,
                  )));
        });
      },
      foregroundColor: Palette.white,
      child: const Icon(
        Icons.add,
      ),
    );
  }

  Widget searchView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 35,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            // color: Palette.liteGrey,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children:  [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle:
                          TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: AppLocalizations.of(context)!.searchNameAndAccount),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget beneficiaryListView() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(halfMargin))),
          child: Column(
            children: [
              searchView(),
              Expanded(
                child: Builder(
                  builder: (context) {
                    return BlocBuilder<GetBeneficiaryBloc, ApiResponseState>(
                      builder: (context, state) {
                        if (state.status == Status.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state.status == Status.completed) {
                          return beneficiaryList(state.data);
                        } else if (state.status == Status.error) {
                          ErrorHandler.handleError(state.exception);
                          LoadingDialog.hide(context);
                          Toastutils.showToast(state.exception.message);
                          return Container();
                        } else {
                          return Container();
                        }
                      },
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget beneficiaryList(BeneficiaryResponse data) {
    beneficiaryResponseDetailsList = data.details!;
    return BlocListener<DeleteBeneficiaryBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
          LoadingDialog.show(context,
              key: ObjectKey(AppLocalizations.of(context)!.deleteBeneficiaryMsg));
        } else if (state.status == Status.completed) {
          Toastutils.showToast(AppLocalizations.of(context)!.beneficiaryDeleted);
          LoadingDialog.hide(context);
          setState(() {
            if (state.data != null) {
              beneficiaryResponseDetailsList.clear();
              beneficiaryResponseDetailsList.addAll(state.data);
            }
          });
        } else if (state.status == Status.error) {
          DialogManager.showErrorDialog(
              title: "Error", description: AppLocalizations.of(context)!.unableToDeleteBeneficiary);
          LoadingDialog.hide(context);
          Toastutils.showToast(state.exception.message);
          ErrorHandler.handleError(state.exception);
        } else {}
      },
      child: Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
              itemCount: beneficiaryResponseDetailsList.length,
              shrinkWrap: true,
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  child: BeneficiaryListItemView(
                    beneficiaryItem: beneficiaryResponseDetailsList[index],
                    beneficiaryEvent: onBeneficiaryEventSelected,
                  ),
                  onTap: () {
                    setState(() {
                      selectedBeneficiary = beneficiaryResponseDetailsList[index];
                      widget.beneficiaryCallback(selectedBeneficiary);
                      //finish the view
                      Navigator.of(context).pop();
                    });

                  },
                );
              }),
        ),
      ),
    );
  }

  void onBeneficiaryEventSelected(
      String event, BeneficiaryResponseDetails beneficiaryItem) {
    if (event == "edit") {
      if (beneficiaryItem != null) {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => AddBeneficiaryView(
                addedBeneficiaryDetail: onAddBeneficiary,
                edit: true,
                editBeneficiaryItem: beneficiaryItem)));
      } else {}

      //
    } else if (event == "delete") {
      if (beneficiaryItem.id != null) {
        DialogManager.showWarningDialog(
            title: AppLocalizations.of(context)!.deleteBeneficiaryTitle,
            description: Strings.deleteBeneficaryWarning,
            callback: () {
              AppLog.i(tag, "deleting beneficiary");
              context
                  .read<DeleteBeneficiaryBloc>()
                  .add(DeleteBeneficiary(beneficiaryItem.id!));
              DialogManager.closeDialog();
            });
      }
    }
  }
}
