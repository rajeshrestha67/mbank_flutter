import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';

class EventView extends StatefulWidget {
  const EventView({super.key});

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  @override
  Widget build(BuildContext context) {
    return loadEventView();
  }

  Widget loadEventView() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: halfPadding),
      child: Container(
        decoration: BoxDecoration(
          color: Palette.getBackgroundColorWithOpacity(),
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          border: Border.all(
            color: Palette.green,
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(halfPadding),
          child: Row(
            children: [
              Image.asset(
                "assets/icons/ic_badge.png",
                height: 30,
                width: 30,
                color: Palette.primaryColor,
              ),
              const SizedBox(width: 4),
              const Flexible(
                child: Text(
                  "mBank मोबाइल बैंकिंग मार्फत IME Pay मा लोड गर्नेलाई गजब को अफर !! रु १००० भन्दा माथि लोड गर्ने ग्राहकहरु लाई रु १०० सम्म cashback !! ",
                  style: TextStyle(fontSize: 11, color: Palette.black),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}
