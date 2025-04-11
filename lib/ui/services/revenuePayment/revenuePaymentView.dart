import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/revenuePayment_bloc.dart';
import 'RevenuePaymentDetailsView.dart';

class RevenuePaymentView extends StatelessWidget {
  const RevenuePaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GovernmentRevenueRepository>(
          create: (context) => GovernmentRevenueRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<RevenuePaymentBloc>(
            create: (context) => RevenuePaymentBloc(
              governmentRevenueRepository:
                  context.read<GovernmentRevenueRepository>(),
            ),
          ),
        ],
        child: const RevenuePaymentViewPage(),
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

  bool voucherCodeError = false;
  bool amountError = false;

  String revenueAmount = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        height: MediaQuery.of(context).size.height * .33,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Palette.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              blurRadius: 5,
              color: Theme.of(context).shadowColor,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              revenuePaymentForm(),
              const SizedBox(height: 16),
              getDetailsButton(),
            ],
          ),
        ),
      ),
    );
  }


  Widget revenuePaymentForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("EBP Number/Rquest Code"),
        const SizedBox(height: 8),
        AppTextField(
          // label: "XXXX-XXXXXX",
          controller: voucherCodeController,
          onChanged: (value) {
            voucherCodeError = false;
            setState(() {
              revenueAmount = value;
            });
          },
          hasError: voucherCodeError,
          errorText:
          voucherCodeError ? "Request Code cannot be empty" : "",
          maxLines: 1,
        ),
        const SizedBox(height: 16),
        const Text("Amount"),
        const SizedBox(height: 8),
        AppTextField(
          // label: "100",
          keyboardType: TextInputType.number,
          controller: amountController,
          onChanged: (value) {
            amountError = false;
            setState(() {
              revenueAmount = value;
            });
          },
          hasError: amountError,
          errorText: amountError ? "Request Code cannot be empty" : "",
          maxLines: 1,
        ),

      ],
    );
  }

  Widget getDetailsButton(){
    return  GestureDetector(
      onTap: () {
        if (voucherCodeController.text.isNotEmpty &&
            amountController.text.isNotEmpty) {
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

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RevenuePaymentDetailsView(
                  voucherCode: voucherCodeController.text,
                  amount: amount,
                ),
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
        } else {
          // Show an error message for empty fields
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Validation Error"),
              content:
              const Text("Voucher Code or amount should not be empty."),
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
      },
      child: const CustomButton(titleName: "Get Details"),
    );
  }
}
