import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponseDetail.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactBloc.dart';
import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CoopContactResponse.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class ContactCoopView extends StatelessWidget {
  const ContactCoopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppToolbarView(titleName: 'Contact Chandragiri'),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                top: 16.0,
                right: 16.0,
                bottom: 65.0,
              ),
              child: BlocBuilder<GetCoopContactBloc, ApiResponseState>(
                builder: (context, state) {
                  if (state.status == Status.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.status == Status.completed) {
                    print("coop detail: ${jsonEncode(state.data)}");
                    return coopContactDetails(state.data);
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
      CoopContactResponse coopContactResponse) {
    return ListView.builder(
      itemCount: 1,
      itemBuilder: (context, index) {
        return ContactUsContainer(
          title: 'email',
          body:  coopContactResponse.detail!.email ?? '',
          icon: Icons.email,
        );
      },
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
              size: 20,
            ),
          ),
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
    );
  }
}
