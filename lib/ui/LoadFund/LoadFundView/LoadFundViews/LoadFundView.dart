import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/LoadFund/ChooseNLoadOptionView/ChooseNLoadOptionModel.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/LoadFundBankListView.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListDetails.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/LoadFundWebView.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/Model/LoadFundDetailsResponse.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/Model/LoadFundDetailsResponseDetails.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/bloc/LoadFundBloc.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/bloc/LoadFundEvent.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/bloc/LoadFundState.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundViews/bloc/Repository/LoadFundViewRepository.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/Model/ServiceChargeResponse.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/Repository/ServiceChargeRepository.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/SerciceChargeState.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/ServiceChargeBloc.dart';
import 'package:mbank_app_flutter/ui/ServiceCharge/bloc/ServiceChargeEvent.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/widgets/AmountChip.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class LoadFundView extends StatefulWidget {
  final ChooseNLoadOptionModelPojo loadFundOptionDetails;
  const LoadFundView({Key? key, required this.loadFundOptionDetails}) : super(key: key);

  @override
  State<LoadFundView> createState() => _LoadFundViewState();
}

class _LoadFundViewState extends State<LoadFundView> {
  late ChooseNLoadOptionModelPojo loadFundOptionDetails;
  void initState() {
    super.initState();
    loadFundOptionDetails = widget.loadFundOptionDetails;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<LoadFundViewRepository>(
                  create: (context) => LoadFundViewRepository()
              ),
              RepositoryProvider<ServiceChargeRepository>(
                create: (context) => ServiceChargeRepository(),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<LoadFundViewBloc>(
                  create: (context) => LoadFundViewBloc(
                    loadFundViewRepository: context.read<LoadFundViewRepository>(),
                  ),
                ),BlocProvider<ServiceChargeBloc>(
                  create: (context) => ServiceChargeBloc(
                    serviceChargeRepository: context.read<ServiceChargeRepository>(),
                  ),
                ),
              ],
              child: LoadFundViews(loadFundOptionDetails: loadFundOptionDetails,),
            )
        ),
      ),
    );
  }
}
class LoadFundViews extends StatefulWidget {
  final ChooseNLoadOptionModelPojo loadFundOptionDetails;
  const LoadFundViews({Key? key, required this.loadFundOptionDetails}) : super(key: key);

  @override
  State<LoadFundViews> createState() => _LoadFundViewsState();
}

class _LoadFundViewsState extends State<LoadFundViews> {

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;
  bool walletNumberError = false;
  bool amountError = false;
  bool chargeError = false;

  final formKey = GlobalKey<FormState>();
  final walletNumberKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();
  final chargeKey = GlobalKey<FormFieldState>();
  final remarksKey = GlobalKey<FormFieldState>();

  TextEditingController walletNumberController =
  TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController chargeController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  late AppLocalizations localizations;
  late ChooseNLoadOptionModelPojo loadFundOptionDetails;
  LoadFundBankListDetails? selectedBankDetails;
  int amountTappedIndex = -1;

  String? minAmount;
  String? maxAmount;

  LoadFundDetailsResponseDetails? loadFundDetails;

  @override

  void initState() {
    super.initState();
    loadFundOptionDetails = widget.loadFundOptionDetails;
    context.read<LoadFundViewBloc>().add(
      LoadFundViewEventDetailsFetch(),
    );
  }

  Widget build(BuildContext context){
    localizations = AppLocalizations.of(context)!;
    return MultiBlocListener(listeners: [
        BlocListener<LoadFundViewBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: UniqueKey());
            } else if (state.status == GlobalApiStatus.completed) {
              LoadingDialog.hide(context);
              // Ensure state.data is of type DefaultResponse for validation
              if (state is LoadFundDetailsApiSuccessState<LoadFundDetailsResponse>) {
                final responseData = state.data;
                if (responseData != null) {
                  setState(() {
                    loadFundDetails = responseData.details;
                    minAmount = responseData.details?.minValue.toString();
                    maxAmount = responseData.details?.maxValue.toString();
                  });
                }
              }
            } else {
              LoadingDialog.hide(context);
              if (state.exception != null) {
                ErrorHandler.handleError(state.exception!); // Handle error properly
              }
            }
          }
      ),
      BlocListener<ServiceChargeBloc, GlobalApiResponseState>(
          listener: (context, state) {
              if (state.status == GlobalApiStatus.completed) {
               if (state is ServiceChargeApiSuccessState<ServiceChargeResponse>){
                final responseData = state.data;
                if (responseData != null) {
                  setState(() {
                    chargeController.text = responseData.details.toString();
                  });
                }
              }
            } else {
              if (state.exception != null) {
                ErrorHandler.handleError(state.exception!); // Handle error properly
              }
            }
          }
      )
    ],
        child: formView()
    );
  }
  Widget formView(){
    localizations = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Stack(
        children: [
          CurvedToolBar(titleName: loadFundOptionDetails.name),
          Padding(
            padding:
            const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: inputFormView(),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget inputFormView() {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          children: [
            AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
              selectedAccount = accountDetails;
              selectedAccountError = false;
            }),
            const SizedBox(height: margin * 1.5),
            if (loadFundOptionDetails.isBankSelectionRequired ?? false) selectBankView(),
            const SizedBox(height: margin),
            amountView(),
            const SizedBox(height: margin),
            MinMaxAmount(),
            const SizedBox(height: margin),
            amountList(),
            const SizedBox(height: margin),
            serviceChargeView(),
            const SizedBox(height: margin),
            remarksField(),
            const SizedBox(height: margin),
            proceedBtn(),
          ],
        ),
      ),
    );
  }
  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          Uri? loadFundURL;
          final bankId = loadFundOptionDetails.isBankSelectionRequired == false
              ? "SCT"
              : selectedBankDetails!.bankCode.toString();

          if (loadFundOptionDetails.optionType == "connectIps"){
             loadFundURL = await LoadFundViewRepository().constructLoadFundConnectIpsURLRequest(
              amount: amountController.text,
              remarks: remarksController.text,
              accountNo: selectedAccount.accountNumber ?? "",
            );
          }else{
             loadFundURL = await LoadFundViewRepository().constructLoadFundUrlRequest(
              amount: amountController.text,
              remarks: remarksController.text,
              accountNo: selectedAccount.accountNumber ?? "",
              bankCode: bankId,
              paymentType: loadFundOptionDetails.paymentType ?? "",
            );
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FundWebViewPage(webUrl: loadFundURL!, loadFundOptionDetails: loadFundOptionDetails,),
            ),
          );
                }
      },
      // ),
    );
  }
  bool validateData() {
    final amountText = amountController.text;
    final amount = double.tryParse(amountText);
    final minAmount = loadFundDetails?.minValue ?? 0;
    final maxAmount = loadFundDetails?.maxValue ?? 0;
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (loadFundOptionDetails.isBankSelectionRequired == true){
      if (selectedBankDetails == null) {
        Toastutils.showToast("Please select bank");
        return false;
      }
    }
    if (amount != null) {
      if (amount < minAmount) {
        Toastutils.showToast("Amount cannot be less than $minAmount");
        return false;
      }
     if (amount > maxAmount) {
        Toastutils.showToast("Amount cannot be greater than $maxAmount");
        return false;
      }
    }
    return true;
  }
  Widget selectBankView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return LoadFundBankListView(
                bankDetailsResult: bankDetailsResult, type: loadFundOptionDetails.optionType.toString(),
              );
            }));
          },
          child: AppSpinner(
              title: selectedBankDetails?.bankName ?? localizations.selectBank),
        ),
        /*Visibility(
            visible: (selectedBankDetails == null),
            child: const Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                "Please select destination bank",
                style: TextStyle(color: Palette.red),
              ),
            ))*/
      ],
    );
  }
  void bankDetailsResult(LoadFundBankListDetails bankDetails) {
    setState(() {
      this.selectedBankDetails = bankDetails;
    });
  }
  Widget amountView() {
    return AppTextField(
      label: localizations.amount,
      keyboardType: TextInputType.number,
      controller: amountController,
      hasError: amountError,
      maxLines: 1,
      isEnabled: true,
      formFieldKey: amountKey,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.amountIsRequired;
        }
        return null;
      },
      onChanged: (value) {
        amountError = false;
        if (amountController.text.isNotEmpty){
          context
              .read<ServiceChargeBloc>()
              .add(ServiceChargeEventRequest(
              amount: amountController.text.toString(),
              id: "26",
              serviceType: ""
          ));
        }
      },
    );
  }

  Widget serviceChargeView() {
    return AppTextField(
      label: localizations.charge,
      keyboardType: TextInputType.number,
      controller: chargeController,
      hasError: chargeError,
      maxLines: 1,
      formFieldKey: chargeKey,
      isEnabled: false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.charge;
        }
        return null;
      },
      onChanged: (value) {},
    );
  }
  Widget remarksField() {
    return AppTextField(
      label: localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 1,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Remarks is required";
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
//${loadFundDetails.minValue ?? 0}
  Widget MinMaxAmount() {
    return Visibility(
      visible: true,
      child: Container(
        alignment: Alignment.centerRight,
        child: Column(
          children: [
            Text("Note: Minimum amount Npr.${loadFundDetails?.minValue ?? 0}",
                style:
            TextStyle(color: Colors
                .red,fontSize: 10.0)),
            Text("Note: Maximum amount Npr. ${loadFundDetails?.maxValue ?? 0}",style: TextStyle(color: Colors
                .red,fontSize: 10.0)),
          ],
        ),
      ),
    );
  }

  Widget amountList() {
    List<String> amountList = [if (minAmount != null) minAmount!,"1000", "2000","3000","4000", "5000"
      ,if (maxAmount != null) maxAmount!];
    return SizedBox(
      height: 40,
      child: ListView.builder(
          itemCount: amountList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return AmountChip(
              amount: amountList[index],
              index: index,
              tappedIndex: amountTappedIndex,
              onTap: (index) {
                amountController.text = amountList[index].toString();
                setState(() {
                  amountTappedIndex = index;
                });
                context
                    .read<ServiceChargeBloc>()
                    .add(ServiceChargeEventRequest(
                    amount: amountList[index].toString(),
                    id: "26",
                    serviceType: ""
                ));
              },
            );
          }),
    );
  }
}

