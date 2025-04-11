import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/services/airlines/flightBookView/FlightBookView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/ContactPersonPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/PassengerDetailPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/PassengerDetailInputView.dart';

class AirlinesPassengerDetailView extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const AirlinesPassengerDetailView({super.key, required this.flightRequestPojo});

  @override
  State<AirlinesPassengerDetailView> createState() => _AirlinesPassengerDetailViewState();
}

class _AirlinesPassengerDetailViewState extends State<AirlinesPassengerDetailView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
      child: MultiBlocProvider(
          providers: [
            RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
          ],
          child: MultiBlocProvider(
              providers: [
                BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>())),
              ],
              child: AirlinesPassengerDetailPage(
                flightRequestPojo: widget.flightRequestPojo,
              ))),
    ));
  }
}

class AirlinesPassengerDetailPage extends StatefulWidget {
  final FlightRequestPojo flightRequestPojo;

  const AirlinesPassengerDetailPage({super.key, required this.flightRequestPojo});

  @override
  State<AirlinesPassengerDetailPage> createState() => _AirlinesPassengerDetailPageState();
}

class _AirlinesPassengerDetailPageState extends State<AirlinesPassengerDetailPage> {
  CustomerDetails? customerDetails;

  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController contactNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final contactNumberKey = GlobalKey<FormFieldState>();
  final contactNameKey = GlobalKey<FormFieldState>();
  final emailAddressKey = GlobalKey<FormFieldState>();

  List<PassengerDetailPojo> passengersList = [];

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());

    if (widget.flightRequestPojo.adultCount != null) {
      for (var i = 0; i < widget.flightRequestPojo.adultCount!; i++) {
        passengersList.add(PassengerDetailPojo(passengerType: "adult", index: i + 1));
      }

      for (var i = 0; i < widget.flightRequestPojo.childCount!; i++) {
        passengersList.add(PassengerDetailPojo(passengerType: "child", index: i + 1));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        customerDetailBlocListener(),
      ],
      child: formView(),
    );
  }

  BlocListener customerDetailBlocListener() {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.completed:
            /**
           * Fetch customer details from DB
           */
            if (state is FetchCustomerDetailFromDbSuccessState) {
              customerDetails = state.data;
              AppLog.e("Passenger details", jsonEncode(customerDetails));
              if (customerDetails != null) {
                contactNumberController.text = customerDetails?.mobileNumber ?? "";
                contactNameController.text = customerDetails?.fullName ?? "";
                emailAddressController.text = customerDetails?.email ?? "";
              }
            }

            break;

          default:
        }
      },
    );
  }

  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Passenger Details"),
        Padding(
          padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
          child: Card(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Billing Details",
                        style: semiMediumTextStyle(Palette.textColor, true),
                      ),
                      const SizedBox(height: halfPadding),
                      Text(
                        "Billing and Booking  details will be sent to below contact details.",
                        style: smallTextStyle(Palette.textColor),
                      ),
                      const SizedBox(height: padding),
                      contactNumberField(),
                      const SizedBox(height: padding),
                      contactNameField(),
                      const SizedBox(height: padding),
                      emailAddressField(),
                      const SizedBox(height: 32),
                      Text("Passenger Details", style: semiMediumTextStyle(Palette.textColor, true)),
                      const SizedBox(height: padding),
                      passengerDetailRootView(),
                      proceedBtn()
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget passengerDetailRootView() {
    return Column(
      children: passengersList
          .asMap()
          .entries
          .map((entry) => PassengerDetailInputView(
                passengerDetailPojo: entry.value,
                flightRequestPojo: widget.flightRequestPojo,
              ))
          .toList(),
    );
  }

  Widget contactNumberField() {
    return AppTextField(
      label: "Contact Number",
      controller: contactNumberController,
      keyboardType: TextInputType.number,
      formFieldKey: contactNumberKey,
      maxLines: 1,
      onChanged: () {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Contact number is required";
        }
        return null;
      },
    );
  }

  Widget contactNameField() {
    return AppTextField(
      label: "Contact Name",
      controller: contactNameController,
      keyboardType: TextInputType.number,
      formFieldKey: contactNameKey,
      maxLines: 1,
      onChanged: () {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Contact name is required";
        }
        return null;
      },
    );
  }

  Widget emailAddressField() {
    return AppTextField(
      label: "Email address (Optional)",
      controller: emailAddressController,
      keyboardType: TextInputType.number,
      //formFieldKey: emailAddressKey,
      maxLines: 1,
      onChanged: () {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Email address is required";
        }
        return null;
      },
    );
  }

  Widget proceedBtn() {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: AppButton(
          text: context.localizations.proceed,
          onPressed: () {
            if (validateData()) {
              ContactPersonPojo contactPersonPojo = ContactPersonPojo(
                  name: contactNameController.text.toString(),
                  mobileNumber: contactNumberController.text.toString(),
                  email: emailAddressController.text.toString());

              widget.flightRequestPojo.contactPersonPojo = contactPersonPojo;
              widget.flightRequestPojo.passengersList = passengersList;

              navigateToPage(
                  context,
                  FlightBookView(
                    flightRequestPojo: widget.flightRequestPojo,
                  ));
            }
          }),
    );
  }

  bool validateData() {
    for (final passenger in passengersList) {
      if (!(passenger.fullNameKey.currentState?.validate() ?? false) && !(passenger.remarksKey.currentState?.validate() ?? false)) {
        return false;
      }
    }
    return true;
  }
}
