import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceBloc.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceState.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/repository/InsuranceRepository.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsurancePojo.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/ui/InsuranceGenericView/InsuranceGenericDetailsView/InsuranceGenericDetailItemView.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class InsuranceGenericDetailsView extends StatelessWidget {
  final InsurancePojo insurancePojo;
  const InsuranceGenericDetailsView({super.key, required this.insurancePojo});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<InsuranceRepository>(
              create: (context) => InsuranceRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<InsuranceBloc>(
                create: (context) => InsuranceBloc(
                  insuranceRepository: context.read<InsuranceRepository>(),
                ),
              ),
            ],
            child:  InsuranceGenericDetailsViews(insurancePojo: insurancePojo,),
          ),
        ),
      ),
    );
  }
}
class InsuranceGenericDetailsViews extends StatefulWidget {
  final InsurancePojo insurancePojo;
  const InsuranceGenericDetailsViews({super.key, required this.insurancePojo});

  @override
  State<InsuranceGenericDetailsViews> createState() => _InsuranceGenericDetailsViewsState();
}

class _InsuranceGenericDetailsViewsState extends State<InsuranceGenericDetailsViews> {
  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<InsuranceBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is InsurancePaymentSuccessState<DefaultResponse>) {
            LoadingDialog.hide(context);
            final response = state.data;
            if (response != null) {
              setState(() {
                navigateToTxnSuccessView(response);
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
        CurvedToolBar(titleName: widget.insurancePojo.service?.service ?? ""),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Column(
              children: [
                Flexible(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                    color: context.surfaceColor,
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                      child: SingleChildScrollView(child: inputFormView()),
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    final details = widget.insurancePojo.insuranceGenericDetails?.params;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AccountSpinnerView(
          onAccountSelected: (AccountDetail accountDetails) {
            //setState(() {
            selectedAccount = accountDetails;
            selectedAccountError = false;
            //});
          },
        ),
        const SizedBox(height: halfPadding,),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: details?.length,
          itemBuilder: (BuildContext context, index) {
            return InsuranceGenericDetailItemView(insuranceGenericKeyValue: details?[index],);
          },
        ),
        const SizedBox(height: halfPadding,),
        proceedBtn()
      ],
    );
  }
  Widget proceedBtn() {
    return AppButton(
        text: context.localizations.proceed,
        onPressed: () async {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
            );
        }
    );
  }
  void mPinAuthenticated(String mPin) {
    InsurancePojo paymentPojo = InsurancePojo(
      hashResponse: widget.insurancePojo.insuranceGenericDetails?.hashMapedResponse,
    );
    context.read<InsuranceBloc>().add(RequestInsurancePaymentEvent(
      serviceIdentifier: widget.insurancePojo.service?.uniqueIdentifier ?? "",
      username: widget.insurancePojo.userName ?? "",
      dob: widget.insurancePojo.dob ?? "",
      amount: widget.insurancePojo.insuranceGenericDetails?.hashResponse?.amount ?? "",
      accountNumber: selectedAccount.accountNumber ?? "",
      mPin: mPin,
      insurancePojo: paymentPojo,
    ));
  }
  void navigateToTxnSuccessView(DefaultResponse responseData) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      String message = responseData.message ?? "";
      String transId = responseData.transactionIdentifier ?? "";
      Map<String, String> data = {
        context.localizations.service: widget.insurancePojo.service?.service ?? "",
        context.localizations.transactionId: transId,
        'Service To': widget.insurancePojo.userName ?? "",
        context.localizations.amount: "${context.localizations.npr} ${widget.insurancePojo.insuranceGenericDetails?.hashResponse?.amount ?? ""}",
      };
      return TransactionSuccessView(
        data: data,
        transactionId: transId,
        message: message,
      );
    }));
  }
}

