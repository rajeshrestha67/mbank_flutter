import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceReceiveRemit/RemittanceReceiveRemitGeneric/RemittanceReceiveRemitInfo.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServices.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceGenericDetailsView/RemittanceGenericDetailsView.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceBloc.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceEvent.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/RemittanceState.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/bloc/Repository/RemittanceRepository.dart';

class RemittanceReceiveRemitView extends StatefulWidget {
  final RemittanceServices remitServices;
  const RemittanceReceiveRemitView({super.key, required this.remitServices});

  @override
  State<RemittanceReceiveRemitView> createState() => _RemittanceReceiveRemitViewState();
}

class _RemittanceReceiveRemitViewState extends State<RemittanceReceiveRemitView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<RemittanceRepository>(create: (context) => RemittanceRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<RemittanceBloc>(
                  create: (context) => RemittanceBloc(
                    remittanceRepository: context.read<RemittanceRepository>(),
                  ),
                )
              ],
              child:  RemittanceReceiveRemitViews(remitServices: widget.remitServices),
            )),
      ),
    );
  }
}

class RemittanceReceiveRemitViews extends StatefulWidget {
  final RemittanceServices remitServices;
  const RemittanceReceiveRemitViews({super.key, required this.remitServices});

  @override
  State<RemittanceReceiveRemitViews> createState() => _RemittanceReceiveRemitViewsState();
}

class _RemittanceReceiveRemitViewsState extends State<RemittanceReceiveRemitViews> {
  TextEditingController controlNumberController = TextEditingController();
  late AppLocalizations localizations;
  final formKey = GlobalKey<FormState>();

  final controlNumberKey = GlobalKey<FormFieldState>();
  bool controlNumberError = false;

  @override
  void dispose() {
    super.dispose();
    controlNumberController.dispose();
  }
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<RemittanceBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is RemittanceReceiveRemitApiSuccessState<RemittanceReceiveRemitInfo>) {
            final response = state.data;
            if (response != null) {
              navigateToPage(
                  context,
                  RemittanceGenericDetailsView(
                    remittanceInfo: response.details,
                    remitServices: widget.remitServices,
                  ));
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
        CurvedToolBar(titleName: widget.remitServices.service),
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
                      child: SingleChildScrollView(child: inputFormView()),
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
          controlNumberField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget controlNumberField() {
    return AppTextField(
      label: widget.remitServices.labelName ?? "",
      keyboardType: TextInputType.text,
      controller: controlNumberController,
      maxLines: 1,
      hasError: controlNumberError,
      formFieldKey: controlNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return widget.remitServices.labelName ?? "";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          if (widget.remitServices.uniqueIdentifier == "ime_remittance"){
            context.read<RemittanceBloc>().add(
                ImeRemittanceReceiveRemitRequest(
                    controlNumber: controlNumberController.text
                )
            );
          }else{ //for generic remittanceView like samsara, esewa, city
            context.read<RemittanceBloc>().add(
                RemittanceReceiveRemitRequest(
                    controlNumber: controlNumberController.text,
                    uniqueIdentifier: widget.remitServices.uniqueIdentifier ?? ""
                )
            );
          }
        }
      },
    );
  }
}
