import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/bloc/CoopContactBloc.dart';


class ContactCoopView extends StatefulWidget {
  const ContactCoopView({Key? key}) : super(key: key);

  @override
  State<ContactCoopView> createState() => _ContactCoopViewState();
}

class _ContactCoopViewState extends State<ContactCoopView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: BlocBuilder<CoopContactBloc, GlobalApiResponseState>(
        builder: (context, state) {
          if (state.status == GlobalApiStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == GlobalApiStatus.completed) {
            AppLog.i("coop detail:", " ${jsonEncode(state.data)}");
            return coopContactDetails(state.data, context);
          } else if (state.status == GlobalApiStatus.error) {
            return Text("Oops! ${state.message}");
          }

          return Container(); // Fallback if no condition matches
        },
      ),
    );
  }

  Widget coopContactDetails(
      CoopContactResponse coopContactResponse, BuildContext context) {
    return CustomScrollView(
      slivers: [
        coopHeader(coopContactResponse, context),
        SliverToBoxAdapter(child: coopContact(context, coopContactResponse)),
      ],
    );
  }

  Widget coopHeader(CoopContactResponse coopContactResponse, BuildContext context) {
    final details = coopContactResponse.detail;
    final headingColor = Theme.of(context).textTheme.bodySmall!.color;
    return SliverAppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
      onStretchTrigger: () async {},
      pinned: true,
      floating: true,
      forceElevated: true,
      expandedHeight: 200,
      stretch: true,
      centerTitle: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Padding(
          padding: EdgeInsets.only(
            left: 8,right: 8
          ),
          child: Text(
            details?.bankName ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: headingColor!,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        collapseMode: CollapseMode.pin,
      ),
    );
  }

  Widget coopContact(BuildContext context, CoopContactResponse coopContactResponse) {
    final details = coopContactResponse.detail;
    final headingColor = Theme.of(context).textTheme.bodySmall!.color;
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height,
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
              title: 'Contact Number',
              body: details?.contactNumber ?? '',
              icon: Icons.phone,
            ),
            const SizedBox(height: 10),
            ContactUsContainer(
              title: 'Address',
              body: details?.address ?? '',
              icon: Icons.location_on,
            ),
            const SizedBox(height: 10),
            ContactUsContainer(
              title: 'Email',
              body: details?.email ?? '',
              icon: Icons.email,
            ),
            const SizedBox(height: 10),
            ContactUsContainer(
              title: 'Facebook',
              body: details?.facebookUrl ?? '',
              icon: Icons.facebook,
            ),
            const SizedBox(height: 10),
            ContactUsContainer(
              title: 'Web',
              body: details?.ibankHost ?? '',
              icon: Icons.language_rounded,
            ),
            const SizedBox(height: 10),
            Text(
              "Contact Us For Any Queries",
              style: mediumTextStyle(headingColor!, false),
            )
          ],
        ),
      ),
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
        // mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Card(
            elevation: 3,
            child: SizedBox(
              height: 40,
              width: 40,
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: Icon(
                  icon,
                  size: 24,
                ),
              ),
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
