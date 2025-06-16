import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/Repository/FeedBackRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/bloc/FeedbackViewBloc.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/Feedback/bloc/FeedbackViewEvent.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';

class LoginFeedBackView extends StatefulWidget {
  const LoginFeedBackView({super.key});

  @override
  State<LoginFeedBackView> createState() => _LoginFeedBackViewState();
}

class _LoginFeedBackViewState extends State<LoginFeedBackView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<FeedBackRepository>(create: (context) => FeedBackRepository()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<FeedBackBloc>(
              create: (context) => FeedBackBloc(
                feedBackRepository: context.read<FeedBackRepository>(),
              ),
            ),
          ],
          child: const FeedBackView(),
        ));
  }
}

class FeedBackView extends StatefulWidget {
  const FeedBackView({super.key});

  @override
  State<FeedBackView> createState() => _FeedBackViewState();
}

class _FeedBackViewState extends State<FeedBackView> {
  final emailController = TextEditingController();
  final descriptionController = TextEditingController();
  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();

  FocusNode emailFocusNode = FocusNode();
  bool isPhoneNumberFieldHidden = false;
  bool emailError = false;

  String emailValue = '';

  @override
  void initState() {
    super.initState();
    _checkAccessOAuth();
  }

  void _checkAccessOAuth() async {
    OAuth? oAuth = await SharedPreferenceManager.getOAuth();
    setState(() {
      isPhoneNumberFieldHidden = oAuth == null;
    });
  }

  Widget build(BuildContext context) {
    return BlocListener<FeedBackBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: const ObjectKey("requesting .."));
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            DefaultResponse response = state.data;
            Toastutils.showToast(response.message ?? "");
            // Navigator.pop(context);
            break;
          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;
          default:
            LoadingDialog.hide(context);
        }
      },
      child: inputBuild(context),
    );
  }

  Widget inputBuild(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade100,
      appBar: AppToolbarView(titleName: 'FeedBack Box'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Container(
              child: feedBackForm(),
            ),
          ),
        ),
      ),
    );
  }

  Widget feedBackForm() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        decoration: BoxDecoration(color: Palette.white, borderRadius: BorderRadius.circular(20.0), boxShadow: const [BoxShadow(spreadRadius: 3, blurRadius: 3, color: Colors.black12)]),
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Drop Your FeedBack",
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 8,
              ),
              Visibility(
                visible: isPhoneNumberFieldHidden,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Name*"),
                    AppTextField(
                      label: '',
                      keyboardType: TextInputType.text,
                      controller: nameController,
                      hasError: emailError,
                      maxLines: 1,
                      errorText: "",
                      onChanged: (value) {
                        emailValue = value;
                        setState(() {
                          emailError = false;
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text("Phone Number *"),
                    AppTextField(
                      label: '',
                      keyboardType: TextInputType.number,
                      controller: phoneNumberController,
                      hasError: emailError,
                      maxLines: 1,
                      errorText: "",
                      onChanged: (value) {
                        emailValue = value;
                        setState(() {
                          emailError = false;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                  ],
                ),
              ),
              const Text("Email *"),
              const SizedBox(
                height: 8,
              ),
              AppTextField(
                label: '',
                keyboardType: TextInputType.text,
                controller: emailController,
                hasError: emailError,
                maxLines: 1,
                errorText: emailError ? "Empty email input" : "",
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height: 8),
              const Text("Description *"),
              const SizedBox(
                height: 8,
              ),
              AppTextField(
                label: '',
                keyboardType: TextInputType.text,
                controller: descriptionController,
                maxLines: 10,
                errorText: '',
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(
                height: 8,
              ),
              proceedButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget proceedButton() {
    return BlocBuilder<FeedBackBloc, GlobalApiResponseState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () async {
            if (isPhoneNumberFieldHidden == true) {
              if (validateContactUsTextFields()) {
                context.read<FeedBackBloc>().add(FeedBackRequestContactUs(name: nameController.text.toString(), phoneNumber: phoneNumberController.text.toString(), email: emailController.text.toString(), message: descriptionController.text.toString()));
              }
            } else {
              if (validateSuggestionTextFields() == true) {
                context.read<FeedBackBloc>().add(FeedBackRequest(message: descriptionController.text.toString(), email: emailController.text.toString()));
              }
            }
          },
          child: const CustomButton(
            titleName: 'Proceed',
          ),
        );
      },
    );
  }

  bool validateContactUsTextFields() {
    String name = nameController.text.toString();
    String number = phoneNumberController.text.toString();
    String email = emailController.text.toString();
    String descr = descriptionController.text.toString();
    if (name.isNotEmpty && number.isNotEmpty && email.isNotEmpty && descr.isNotEmpty) {
      return true;
    } else {
      DialogManager.showErrorDialog(description: "Fields are empty.");
      return false;
    }
  }

  bool validateSuggestionTextFields() {
    String email = emailController.text.toString();
    String descr = descriptionController.text.toString();
    if (email.isNotEmpty && descr.isNotEmpty) {
      return true;
    } else {
      DialogManager.showErrorDialog(description: "Fields are empty.");
      return false;
    }
  }
}
