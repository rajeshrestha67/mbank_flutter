import 'dart:async';

import 'package:flutter/material.dart';

import '../../support/utils/extensions/AppLog.dart';

class WidgetBindingExample extends StatefulWidget {
  const WidgetBindingExample({super.key});

  @override
  State<WidgetBindingExample> createState() => _WidgetBindingExampleState();
}

class _WidgetBindingExampleState extends State<WidgetBindingExample>
    with WidgetsBindingObserver {
  late Timer timer;
  int count = 0;
  bool active = true;
  String tag = "WidgetBinding";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if(active){
        setState(() {
          count += 1;
        });
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer.cancel();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      active = true;
      AppLog.i(tag,"$state app is resumed");
    } else if (state == AppLifecycleState.paused) {
      active = false;
      AppLog.i(tag,"$state app is paused");
    } else if (state == AppLifecycleState.inactive) {
      active = false;
      AppLog.i(tag,"$state app is inactive");
    } else if (state == AppLifecycleState.detached) {
      AppLog.i(tag,"$state app is detached");
    }
  }

  @override
  void didChangePlatformBrightness() {
    // TODO: implement didChangePlatformBrightness
    super.didChangePlatformBrightness();
    AppLog.i(tag,"app Brightness chage");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Timer",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              Text(
                "$count",
                style: const TextStyle(
                  fontSize: 45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
