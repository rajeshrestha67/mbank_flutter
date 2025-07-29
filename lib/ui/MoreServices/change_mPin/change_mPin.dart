import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/changeMpinBloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/changeMpinEvent.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/changeMpinState.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/repository/changeMpinRespository.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';

class ChangeMPin extends StatelessWidget {
  const ChangeMPin({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<ChangeMpinRepository>(
                  create: (context) => ChangeMpinRepository()
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ChangeMpinBloc>(
                  create: (context) => ChangeMpinBloc(
                    changeMpinRepository: context.read<ChangeMpinRepository>(),
                  ),
                )
              ],
              child:const ChangeMPins(),
            )
        ),
      ),
    );
  }
}

class ChangeMPins extends StatefulWidget {
  const ChangeMPins({super.key});

  @override
  State<ChangeMPins> createState() => _ChangeMPinsState();
}

class _ChangeMPinsState extends State<ChangeMPins> {
  final oldMPinController = TextEditingController();
  final newMPinController = TextEditingController();
  final reEnterMPinController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool oldMpinError = false;
  final oldMpinKey = GlobalKey<FormFieldState>();

  bool newMpinError = false;
  final newMpinKey = GlobalKey<FormFieldState>();

  bool reEnterMpinError = false;
  final reEnterMpinKey = GlobalKey<FormFieldState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangeMpinBloc, GlobalApiResponseState>(
      listener: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          LoadingDialog.show(context, key: UniqueKey());
        } else if (state.status == GlobalApiStatus.completed) {
          LoadingDialog.hide(context);
          if (state is ChangeMpinApiSuccessState<DefaultResponse>) {
            final response = state.data;
            if (response != null){
              DialogManager.showInfoDialogWithAction(
                title: "Info",
                description: "Pin Changed Successfully.",
                callback: () {
                  SharedPreferenceManager.setShowBioMetricFingerPrintDialog(true);
                  SharedPreferenceManager.setFingerPrintLoginEnableClicked(false);
                  SharedPreferenceManager.setFingerPrintDialog(false);
                  SharedPreferenceManager.setFingerPrintPaymentEnableClicked(false);
                  Navigator.of(context).pop();
                  Navigator.pushNamed(context, RouteConstants.loginView);
                },
              );
            }
          }
        } else if (state.status == GlobalApiStatus.error) {
          LoadingDialog.hide(context);
          if (state.exception != null) {
            ErrorHandler.handleError(state.exception!);
          }
        }
      },
      child: formView(),
    );
  }

  Widget formView(){
    return Stack(
      children: [
        CurvedToolBar(titleName: "Change mPin"),
        Padding(
          padding:
          const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    color: context.surfaceColor,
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
        children: [
          const SizedBox(height: margin),
          textFieldMPin(
            AppLocalizations.of(context)!.enterYourOldPin,
            oldMPinController,
            oldMpinError,
            oldMpinKey,
          ),
          const SizedBox(height: margin),
          textFieldMPin(
            AppLocalizations.of(context)!.enterYourNewPin,
            newMPinController,
            newMpinError,
            newMpinKey,
          ),
          const SizedBox(height: margin),
          textFieldMPin(
            AppLocalizations.of(context)!.reTypeYourNewPin,
            reEnterMPinController,
            reEnterMpinError,
            reEnterMpinKey,
          ),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget textFieldMPin( String labelText, TextEditingController controller, bool errorMPin, GlobalKey<FormFieldState> fieldKey) {
    return AppTextField(
      label: labelText,
      keyboardType: TextInputType.number,
      controller: controller,
      maxLines: 1,
      hasError: errorMPin,
      formFieldKey: fieldKey,
      obscureText: true,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please $labelText";
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (newMPinController.text != reEnterMPinController.text) {
      Toastutils.showToast("New mPin and confirm mPin not matched.");
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text:  context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          final addNewHashMap = <String, String>{};
          addNewHashMap["oldmPin"] = oldMPinController.text;
          addNewHashMap["newmPin"] = newMPinController.text;
          addNewHashMap["remPin"] = reEnterMPinController.text;
          context.read<ChangeMpinBloc>().add(ChangeMpinEventRequest(params: addNewHashMap));
        }
      },
    );
  }
}
