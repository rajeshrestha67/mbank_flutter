import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/ExpressBankTransferBankList/ExpressBankTransferBankListView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/repository/ExpressBankTransferRepository.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/services/ContactPickerService/ContactPickerService.dart';

class ExpressBankTransferView extends StatefulWidget {
  final String titleName;
  const ExpressBankTransferView({super.key, required this.titleName});

  @override
  State<ExpressBankTransferView> createState() => _ExpressBankTransferViewState();
}

class _ExpressBankTransferViewState extends State<ExpressBankTransferView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
        body: SafeArea(
            child: MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => ExpressBankTransferRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ExpressBankTransferBloc>(
              create: (context) =>
                  ExpressBankTransferBloc(expressBankTransferRepository: context.read<ExpressBankTransferRepository>())),
        ],
        child: ExpressBankTransferViews(titleName: widget.titleName,),
      ),
    )));
  }
}
class ExpressBankTransferViews extends StatefulWidget {
  final String titleName;
  const ExpressBankTransferViews({super.key, required this.titleName});

  @override
  State<ExpressBankTransferViews> createState() => _ExpressBankTransferViewsState();
}

class _ExpressBankTransferViewsState extends State<ExpressBankTransferViews> {
  TextEditingController receiversAccountNumController = TextEditingController();
  TextEditingController receiversAccountHolderNameController = TextEditingController();
  TextEditingController receiversMobileNumController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarkController = TextEditingController();


  final formKey = GlobalKey<FormState>();

  bool receiversAccountNumError = false;
  final receiversAccountNumKey = GlobalKey<FormFieldState>();
  bool receiversAccountHolderNameError = false;
  final receiversAccountHolderNameKey = GlobalKey<FormFieldState>();
  bool receiversMobileNumError = false;
  final receiversMobileNumKey = GlobalKey<FormFieldState>();
  bool amountError = false;
  final amountKey = GlobalKey<FormFieldState>();
  bool remarkError = false;
  final remarkKey = GlobalKey<FormFieldState>();

  ExpressBankTrasnsferBankListDetails? selectedBankDetails;
  bool isMobileReceiverSelected = true;
  String receiversAccountNumber = "";
  String isMobile = "";

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExpressBankTransferBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            if (state is ExpressBankTransferBankListApiSuccessState) {
              LoadingDialog.hide(context);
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
      child: formView(),
    );
  }
  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.titleName),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    color: context.surfaceColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(halfPadding),
                      child: DefaultTabController(
                          length: 2,
                          child: tabBarView()),
                    ),
                  ),
                ],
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
          // height: 60,
          padding:  EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: TabBar(
            onTap: (index){
              if (index == 0){
                updateReceiverView(isMobileReceiver: true);
              }else{
                updateReceiverView(isMobileReceiver: false);
              }
            },
            indicator: BoxDecoration(
              color: Palette.primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(12.0)),
            ),
            labelStyle: regularTextStyle(Colors.white, false),
            unselectedLabelStyle: regularTextStyle(Colors.white, false),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerHeight: 0,
            tabs: const [
              Tab(text: "Using Recipient's \n Mobile Number",height: 45,),
              Tab(text: "Using Recipient's \n Account Number", height: 45,),
            ],
          ),
        ),
        const SizedBox(height: 8.0),
        SingleChildScrollView(
          child: fieldView(),
        ),
      ],
    );
  }
  void updateReceiverView({required bool isMobileReceiver}) {
    setState(() {
      isMobileReceiverSelected = isMobileReceiver;
      selectedBankDetails = null;
      receiversAccountNumController.clear();
      receiversAccountHolderNameController.clear();
      receiversMobileNumController.clear();
      amountController.clear();
      remarkController.clear();
      isMobile = isMobileReceiver ? "Y" : "N";
    });

  }

  Widget fieldView() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(height: smallPadding),
          selectBankView(),
          const SizedBox(height: smallPadding),
          ReceiversAccNumberField(),
          if (!isMobileReceiverSelected) ...[
            const SizedBox(height: smallPadding),
            ReceiversAccNameField(),
            const SizedBox(height: smallPadding),
          ],
          if (isMobileReceiverSelected) ...[
            const SizedBox(height: smallPadding),
            Row(
              children: [
                Expanded(child: ReceiversMobileNumField()),
                const SizedBox(width: margin),
                GestureDetector(
                  onTap: () async {
                    final ContactPickerService contactPickerService = ContactPickerService(localizations: context.localizations);
                    final selectedNumber = await contactPickerService.pickContact();
                    if (!mounted) return;
                    if (selectedNumber != null) {
                      onNumberSelected(selectedNumber);
                    } else {
                      Toastutils.showToast(context.localizations.nophonenumberavailable);
                    }
                  },
                  child: Container(
                    height: 48,
                    width: 45,
                    decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, borderRadius: const BorderRadius.all(Radius.circular(8))),
                    child: Center(
                      child: Image.asset(
                        'assets/icons/ic_new_phonebook.png',
                        fit: BoxFit.fill,
                        width: 28,
                        height: 28,
                        color: Palette.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: smallPadding),
          ],
          amountField(),
          const SizedBox(height: smallPadding),
          remarksField(),
          const SizedBox(height: smallPadding),
          proceedBtn(),
        ],
      ),
    );
  }
  void onNumberSelected(String selectedNumber) {
    setState(() {
      this.receiversMobileNumController.text = selectedNumber;
    });
  }
  Widget selectBankView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return ExpressBankTransferBankListView(
                bankListDidClicked: bankDetailsResult, isMobileReceiver: isMobileReceiverSelected,
              );
            }));
          },
          child: AppSpinner(title: selectedBankDetails?.institutionName ?? context.localizations.selectBank),
        ),
      ],
    );
  }

  void bankDetailsResult(ExpressBankTrasnsferBankListDetails bankDetails) {
    setState(() {
      this.selectedBankDetails = bankDetails;
    });
  }
  Widget ReceiversAccNumberField() {
    return AppTextField(
      label:"Receivers Account Number",
      keyboardType: TextInputType.text,
      controller: receiversAccountNumController,
      maxLines: 1,
      hasError: receiversAccountNumError,
      formFieldKey: receiversAccountNumKey,
      onChanged: (value) {},
      validator: (value) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Account Number";
          }
        return null;
      },
    );
  }
  Widget ReceiversAccNameField() {
    return AppTextField(
      label:"Receivers Account Holder Name",
      keyboardType: TextInputType.text,
      controller: receiversAccountHolderNameController,
      maxLines: 1,
      hasError: receiversAccountHolderNameError,
      formFieldKey: receiversAccountHolderNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (!isMobileReceiverSelected) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Account Holder Name";
          }
        }
        return null;
      },
    );
  }
  Widget ReceiversMobileNumField() {
    return AppTextField(
      label:"Receivers Mobile Number",
      keyboardType: TextInputType.text,
      controller: receiversMobileNumController,
      maxLines: 1,
      hasError: receiversMobileNumError,
      formFieldKey: receiversMobileNumKey,
      onChanged: (value) {},
      validator: (value) {
        if (isMobileReceiverSelected) {
          if (value == null || value.isEmpty) {
            return "Enter Receivers Mobile Number";
          }
        }
        return null;
      },
    );
  }
  Widget amountField() {
    return AppTextField(
      label:"Amount",
      keyboardType: TextInputType.text,
      controller: amountController,
      maxLines: 1,
      hasError: amountError,
      formFieldKey: amountKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Amount";
        }
        return null;
      },
    );
  }
  Widget remarksField() {
    return AppTextField(
      label:"Remarks",
      keyboardType: TextInputType.text,
      controller: remarkController,
      maxLines: 1,
      hasError: remarkError,
      formFieldKey: remarkKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter remarks";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (selectedBankDetails == null) {
      Toastutils.showToast("Please select bank");
      return false;
    }
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {

        }
      },
    );
  }
}
