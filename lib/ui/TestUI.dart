import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {
  double width = 0;

  TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body:stack2() ,
      ),
    );
  }

  Widget stack1(){
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        Positioned(
          child: Container(
            height: 400,
            color: Palette.primaryColor,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(padding),
          child: Container(
            height: 200,
            color: Palette.accentColor,
          ),
        )
      ],
    );
  }

  Widget stack2(){
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: constraints.maxHeight * .6 + 70, //70 for bottom
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    bottom: 70, // to shift little up
                    left: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(20),
                        ),
                      ),
                      width: constraints.maxWidth,
                      height: constraints.maxHeight * 0.6,
                    ),
                  ),
                  Positioned(
                    top: constraints.maxHeight * .4,
                    height: 400,
                    left: 10,
                    right: 10,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Card(
                        child: Container(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
