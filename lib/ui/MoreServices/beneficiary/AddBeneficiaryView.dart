import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BeneficiaryRepository.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchBloc.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/SelectBranchView/SelectBranchView.dart';
import 'package:mbank_app_flutter/ui/MoreServices/beneficiary/bloc/BeneficiaryBloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/beneficiary/bloc/BeneficiaryState.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'bloc/BeneficiaryEvent.dart';

class AddBeneficiaryView extends StatefulWidget {
  final Function(List<BeneficiaryDetails>) addedBeneficiaryDetail;
  final bool edit;
  final BeneficiaryDetails? editBeneficiaryItem;

  const AddBeneficiaryView({
    Key? key,
    required this.addedBeneficiaryDetail,
    required this.edit,
    this.editBeneficiaryItem,
  }) : super(key: key);

  @override
  State<AddBeneficiaryView> createState() => _AddBeneficiaryViewState();
}

class _AddBeneficiaryViewState extends State<AddBeneficiaryView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<BeneficiaryRepository>(create: (context) => BeneficiaryRepository()),
            RepositoryProvider<CoopBranchRepository>(create: (context) => CoopBranchRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<BeneficiaryBloc>(create: (context) => BeneficiaryBloc(beneficiaryRepository: context.read<BeneficiaryRepository>())),
              BlocProvider<CoopBranchBloc>(
                create: (context) => CoopBranchBloc(
                  coopBranchRepository: context.read<CoopBranchRepository>(),
                ) /*..add(CoopBranchDetailFetchEvent())*/,
              ),
            ],
            child: AddUpdateBeneficiaryPage(
              addedBeneficiaryDetail: widget.addedBeneficiaryDetail,
              edit: widget.edit,
              editBeneficiaryItem: widget.editBeneficiaryItem,
            ),
          )),
    );
  }
}

class AddUpdateBeneficiaryPage extends StatefulWidget {
  final Function(List<BeneficiaryDetails>) addedBeneficiaryDetail;
  final bool edit;
  final BeneficiaryDetails? editBeneficiaryItem;

  const AddUpdateBeneficiaryPage({
    Key? key,
    required this.addedBeneficiaryDetail,
    required this.edit,
    this.editBeneficiaryItem,
  }) : super(key: key);

  @override
  State<AddUpdateBeneficiaryPage> createState() => _AddUpdateBeneficiaryPageState();
}

class _AddUpdateBeneficiaryPageState extends State<AddUpdateBeneficiaryPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  //add Beneficiary View Data
  late BeneficiaryDetails beneficiaryEditDetails;
  String accountNumberText = '';
  String? branchName = 'Select Branch';

  final formKey = GlobalKey<FormState>();
  final accountNumberKey = GlobalKey<FormFieldState>();
  final accountHoldersNameKey = GlobalKey<FormFieldState>();

  //branch
  CoopBranchResponseDetails? selectedCoopBranch;
  List<CoopBranchResponseDetails> coopBranchList = [];

  late BeneficiaryDetails beneficiaryDetail;

  List<BeneficiaryDetails> beneficiaryDetailsList = [];

  late AppLocalizations localizations;

  @override
  void initState() {
    super.initState();
    context.read<CoopBranchBloc>().add(CoopBranchDetailFetchEvent());
    if (widget.editBeneficiaryItem != null) {
      beneficiaryEditDetails = widget.editBeneficiaryItem!;
      nameController.text = beneficiaryEditDetails.name.toString();
      accountNumberController.text = beneficiaryEditDetails.accountNumber.toString();
      branchName = beneficiaryEditDetails.bankBranchName.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Palette.getBackgroundColorWithOpacity(),
          child: Expanded(
              child: SingleChildScrollView(
            child: MultiBlocListener(
              listeners: [
                BlocListener<BeneficiaryBloc, GlobalApiResponseState>(
                  listener: (context, state) {
                    if (state.status case GlobalApiStatus.loading) {
                      LoadingDialog.show(context, key: UniqueKey());
                    } else if (state.status case GlobalApiStatus.completed) {
                      LoadingDialog.hide(context);

                      //beneficiary added
                      if (state is BeneficiaryAddSuccessState) {
                        Toastutils.showToast(localizations.beneficiaryAdded);
                        addBeneficiary(state.data);
                      }

                      //beneficiary updated
                      if (state is BeneficiaryUpdateSuccessState) {
                        Toastutils.showToast(localizations.beneficiaryUpdated);
                        addBeneficiary(state.data);
                      }
                    } else {
                      LoadingDialog.hide(context);
                      ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                    }
                  },
                ),
                BlocListener<CoopBranchBloc, GlobalApiResponseState>(
                  listener: (context, state) {
                    if (state.status case GlobalApiStatus.loading) {
                      LoadingDialog.show(context, key: UniqueKey());
                    } else if (state.status case GlobalApiStatus.completed) {
                      LoadingDialog.hide(context);

                      //coop branch fetch success
                      if (state is CoopBranchFetchSuccessState) {
                        CoopBranchResponse coopBranchResponse = state.data;
                        coopBranchList = coopBranchResponse.details ?? [];
                        if (coopBranchList.isNotEmpty) {
                          setCoopBranchForEdit();
                        }
                      }
                    } else {
                      LoadingDialog.hide(context);
                      ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                    }
                  },
                ),
              ],
              child: formInputView(),
            ),
          )),
        ),
      ),
    );
  }

  Widget formInputView() {
    return Stack(children: [
      CurvedToolBar(titleName: localizations.addBeneficiary),
      Padding(
        padding: const EdgeInsets.only(left: halfMargin, right: halfMargin, bottom: halfMargin, top: curvedToolbarBottomMargin),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Card(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            child: Padding(
              padding: const EdgeInsets.all(halfMargin),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    accountHolderNameField(),
                    accountNumberField(),
                    selectBranchField(),
                    submitButton(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }

  Widget accountHolderNameField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: Strings.enterName,
        keyboardType: TextInputType.text,
        controller: nameController,
        maxLines: 1,
        key: accountHoldersNameKey,
        onChanged: (value) {},
        validator: (value) {
          if (value == null || value.isEmpty) {
            return localizations.accountHoldersNameIsRequired;
          }
          return null;
        },
      ),
    );
  }

  Widget accountNumberField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: Strings.enterAccountNumber,
        keyboardType: TextInputType.text,
        controller: accountNumberController,
        maxLines: 1,
        key: accountNumberKey,
        onChanged: (value) {},
        validator: (value) {
          if (value == null || value.isEmpty) {
            return localizations.destinationAccountNumberIsRequired;
          }
          return null;
        },
      ),
    );
  }

  Widget selectBranchField() {
    return GestureDetector(
      onTap: () {
        setState(() {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => SelectBranchView(bankBranchDetails: branchSelected),
          ));
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(halfMargin),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(
              Radius.circular(15),
            ),
            // color: Palette.white,
            color: Theme.of(context).colorScheme.background,
            border: Border.all(
              color: Palette.grey,
              width: 1,
            ),
          ),
          child: Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      branchName ?? "",
                      maxLines: 1,
                      style: const TextStyle(
                        fontFamily: Strings.fontFamily,
                        fontSize: smallTextSize,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                  width: 20,
                  child: Icon(Icons.arrow_drop_down, size: 20),
                ),
                const SizedBox(width: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }

  branchSelected(CoopBranchResponseDetails data) {
    setState(() {
      selectedCoopBranch = data;
      branchName = selectedCoopBranch?.name ?? "";
    });
  }

  Widget submitButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (validateData()) {
            if (branchName == "Select Branch") {
              Toastutils.showToast("Branch not selected");
            } else {
              if (widget.edit) {
                beneficiaryDetail = BeneficiaryDetails(
                  name: nameController.text.toString(),
                  accountNumber: accountNumberController.text.toString(),
                  bankBranchId: selectedCoopBranch?.id ?? 0,
                  id: beneficiaryEditDetails.id,
                  bankName: beneficiaryEditDetails.bankName,
                  bankBranchName: selectedCoopBranch?.name ?? "",
                  branchCode: selectedCoopBranch?.branchCode ?? "",
                  bankId: selectedCoopBranch?.bankId ?? 0,
                );

                context.read<BeneficiaryBloc>().add(UpdateBeneficiary(beneficiaryDetail));
              } else {
                beneficiaryDetail = BeneficiaryDetails(
                    name: nameController.text, accountNumber: accountNumberController.text, bankBranchId: selectedCoopBranch?.id ?? 0);

                context.read<BeneficiaryBloc>().add(AddBeneficiary(beneficiaryDetail));
              }
            }
          }
        });
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomButton(
          titleName: widget.edit ? Strings.update : Strings.submit,
        ),
      ),
    );
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectedCoopBranch == null) {
      Toastutils.showToast("Please select branch");
      return false;
    }
    return true;
  }

  void addBeneficiary(List<BeneficiaryDetails> data) {
    beneficiaryDetailsList = data;
    widget.addedBeneficiaryDetail(beneficiaryDetailsList);
    Navigator.of(context).pop();
  }

  setCoopBranchForEdit() {
    if (widget.edit && widget.editBeneficiaryItem != null && coopBranchList.isNotEmpty) {
      coopBranchList.forEach((branch) {
        if (branch.branchCode == widget.editBeneficiaryItem?.branchCode) {
          selectedCoopBranch = branch;
        }
      });
    }
  }
}
