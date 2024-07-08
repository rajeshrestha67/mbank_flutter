import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactBloc.dart';
import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CoopContactResponse.dart';
import '../../custom/appToolbar/AppToolbar.dart';
import '../../decoration/TextStyleManager.dart';

class ContactCoopView extends StatelessWidget {
  const ContactCoopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade100,
      body: Column(
        children: [
          AppToolbarView(titleName: 'Contact Us'),
          Expanded(
            child: SingleChildScrollView(
              child: BlocBuilder<GetCoopContactBloc, ApiResponseState>(
                builder: (context, state) {
                  if (state.status == Status.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == Status.completed) {
                    AppLog.i("coop detail:", " ${jsonEncode(state.data)}");
                    return coopContactDetails(state.data, context);
                  } else if (state.status == Status.error) {
                    return Text("Oops! ${state.message}");
                  }

                  return Container(); // Fallback if no condition matches
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget coopContactDetails(
      CoopContactResponse coopContactResponse, BuildContext context) {
    final details = coopContactResponse.detail;
    final headingColor = Theme.of(context).textTheme.bodySmall!.color;
    return Column(
      children: [
        const SizedBox(height: 50),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: padding),
          child: Text(
            details!.bankName ?? '',
            style: mediumHeadingStyle(headingColor!),
          ),
        ),
        const SizedBox(height: 50),
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * .75,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            boxShadow: [
              BoxShadow(
                spreadRadius: 3,
                blurRadius: 3,
                color: Theme.of(context).shadowColor,
              )
            ],
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(50.0),
              topLeft: Radius.circular(50.0),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: padding, vertical: doublePadding),
            child: Column(
              children: [
                ContactUsContainer(
                  title: 'Contact Number', // Example title
                  body: details.contactNumber ?? '', // Example body
                  icon: Icons.phone, // Example icon
                ),
                const SizedBox(height: 10),
                ContactUsContainer(
                  title: 'Address', // Example title
                  body: details.address ?? '', // Example body
                  icon: Icons.location_on, // Example icon
                ),
                const SizedBox(height: 10),
                ContactUsContainer(
                  title: 'Email', // Example title
                  body: details.email ?? '', // Example body
                  icon: Icons.email, // Example icon
                ),
                const SizedBox(height: 10),
                ContactUsContainer(
                  title: 'Facebook', // Example title
                  body: details.facebookUrl ?? '', // Example body
                  icon: Icons.facebook, // Example icon
                ),
                const SizedBox(height: 10),
                ContactUsContainer(
                  title: 'Web', // Example title
                  body: details.ibankHost ?? '', // Example body
                  icon: Icons.language_rounded, // Example icon
                ),
                const SizedBox(height: 10),
                Text(
                  "Contact Us For Any Queries",
                  style: mediumTextStyle(headingColor),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ContactUsContainer extends StatelessWidget {
  final String title;
  final String body;
  final IconData icon;

  const ContactUsContainer({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 3,
            child: Icon(
              icon,
              size: 30,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: padding),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: padding),
                  child: Text(
                    body,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
