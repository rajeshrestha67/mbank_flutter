import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/beneficiary/AddBeneficiaryView.dart';
import 'package:mbank_app_flutter/ui/beneficiary/widget/BeneficiaryListItem.dart';

import '../../configs/Palette.dart';
import '../../network/ErrorHandler.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../custom/appToolbar/AppToolbar.dart';
import 'bloc/BeneficiaryBloc.dart';
import 'bloc/BeneficiaryEvent.dart';

class SelectBeneficiaryView extends StatefulWidget {
  final Function(BeneficiaryResponseDetails) beneficiaryCallback;

  const SelectBeneficiaryView({Key? key, required this.beneficiaryCallback})
      : super(key: key);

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
          child: BeneficiaryPage(
            beneficiaryCallback: widget.beneficiaryCallback,
          )),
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

  List<BeneficiaryResponseDetails> beneficiaryResponseDetailsList = [];
  late BeneficiaryResponseDetails selectedBeneficiary;

  @override
  void initState() {
    super.initState();
  }

  onAddBeneficiary(List<BeneficiaryResponseDetails> data) {
    setState(() {
      beneficiaryResponseDetailsList=data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: floatingActionView(),
        body: SafeArea(
          child: Column(
            children: [
              const AppToolbarView(titleName: Strings.selectBeneficiary),
              beneficiaryListView()
            ],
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
            color: Palette.liteGrey),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              SizedBox(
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
                      hintStyle: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: Strings.searchNameAndAccount),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget beneficiaryListView() {
    return BlocBuilder<GetBeneficiaryBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const CircularProgressIndicator();
        } else if (state.status == Status.completed) {
          return beneficiaryList(state.data);
        } else if (state.status == Status.error) {
          ErrorHandler.handleError(state.exception);
          return Container();
        } else {
          return Container();
        }
      },
    );
  }

  Widget beneficiaryList(BeneficiaryResponse data) {
    beneficiaryResponseDetailsList = data.details!;
    return BlocListener<DeleteBeneficiaryBloc, ApiResponseState>(
      listener: (context, state) {
        if (state.status == Status.loading) {
          LoadingDialog.show(context,
              key: ObjectKey("deleting beneficiary. Please wait..."));
        } else if (state.status == Status.completed) {
          Toastutils.showToast("beneficiary deleted.");
          LoadingDialog.hide(context);
          AppLog.i("select beneficiary",
              "list : ${beneficiaryResponseDetailsList.length}");
          setState(() {});
        } else if (state.status == Status.error) {
          DialogManager.showErrorDialog(
              title: "Error", description: "Unable to delete beneficiary");
        } else {}
      },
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
                selectedBeneficiary = beneficiaryResponseDetailsList[index];
                widget.beneficiaryCallback(selectedBeneficiary);
                //finish the view
                Navigator.of(context).pop();
              },
            );
          }),
    );
  }

  void onBeneficiaryEventSelected(
      String event, BeneficiaryResponseDetails beneficiaryItem) {
    if (event == "edit") {
      //
    } else if (event == "delete") {
      if (beneficiaryItem.id != null) {
        DialogManager.showWarningDialog(
            title: "Delete Beneficiary?",
            description:
                "Beneficiary will be deleted, Do you want to delete it?",
            callback: () {
              context
                  .read<DeleteBeneficiaryBloc>()
                  .add(DeleteBeneficiary(beneficiaryItem.id!));
            });
      }
    }
  }
}
