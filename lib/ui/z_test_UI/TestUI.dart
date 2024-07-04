import 'package:flutter/material.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {
  double width = 0;

  TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text("Test UI"),
        ),
      ),
    );
  }


}
