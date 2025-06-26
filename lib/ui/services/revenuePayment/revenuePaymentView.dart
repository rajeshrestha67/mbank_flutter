import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/RevenuePaymentState.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/revenuePayment_bloc.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernmentRevenueResponseDetails.dart';
import 'RevenuePaymentDetailsView.dart';

class RevenuePaymentView extends StatelessWidget {
  const RevenuePaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<GovernmentRevenueRepository>(
              create: (context) => GovernmentRevenueRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<RevenuePaymentBloc>(
                create: (context) => RevenuePaymentBloc(
                  governmentRevenueRepository: context.read<GovernmentRevenueRepository>(),
                ),
              ),
            ],
            child: const RevenuePaymentViewPage(),
          ),
        ),
      ),
    );
  }
}

class RevenuePaymentViewPage extends StatefulWidget {
  const RevenuePaymentViewPage({super.key});

  @override
  State<RevenuePaymentViewPage> createState() => _RevenuePaymentViewPageState();
}

class _RevenuePaymentViewPageState extends State<RevenuePaymentViewPage> {
  TextEditingController voucherCodeController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final voucherCodeKey = GlobalKey<FormFieldState>();
  final amountKey = GlobalKey<FormFieldState>();

  bool voucherCodeError = false;
  bool amountError = false;
  String revenueAmount = '';

  @override
  Widget build(BuildContext context) {
    return BlocListener<RevenuePaymentBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is RevenueDetailsSuccessState<GovernmentRevenueResponse>) {
            print("objectGete");
            final response = state.data;
            if (response != null) {
              setState(() {
                navigateToPage(
                    context,
                    RevenuePaymentDetailsView(
                      voucherCode: voucherCodeController.text,
                      amount: amountController.text,
                      revenueResponseDetails: response.details,
                    ));
              });
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!); // Handle error properly
          }
        }
      },
      child: formView(),
    );
  }
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Revenue"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: inputFormView(),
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
  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          revenuePaymentForm(),
        ],
      ),
    );
  }

  Widget revenuePaymentForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        voucherField(),
        const SizedBox(height: halfPadding),
        amountField(),
        const SizedBox(height: halfPadding),
        getDetailsButton(),
      ],
    );
  }
  Widget voucherField() {
    return AppTextField(
      label: "EBP Number/Request Code",
      keyboardType: TextInputType.text,
      controller: voucherCodeController,
      maxLines: 1,
      hasError: voucherCodeError,
      formFieldKey: voucherCodeKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Request Code cannot be empty";
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  Widget amountField() {
    return AppTextField(
      label: "Amount",
      keyboardType: TextInputType.number,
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
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget getDetailsButton(){
    return  GestureDetector(
      onTap: () {
        if (validateData()){
          // Convert amountController text to double
          double amount =
              double.tryParse(amountController.text) ?? 0.0;

          if (amount > 0) {
            context.read<RevenuePaymentBloc>().add(
              FetchRevenuePaymentDetails(
                voucherCode: voucherCodeController.text,
                amount: amount,
              ),
            );
          } else {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Invalid Amount"),
                content: const Text(
                    "Amount should be a valid number and greater than 0."),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("OK"),
                  ),
                ],
              ),
            );
          }
        }
      },
      child: const CustomButton(titleName: "Get Details"),
    );
  }
}
