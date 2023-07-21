import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {
  TestUI({Key? key}) : super(key: key);

  final _controller = PageController(viewportFraction: 0.7);

  List<Widget> buildPages(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return [
      Container(
        width: width,
        height: 150,
        color: Palette.accentColor,
      ),
      Container(
        width: width,
        height: 150,
        color: Palette.primaryColor,
      ),
      Container(
        width: width,
        height: 150,
        color: Palette.red,
      ),
      Container(
        width: width,
        height: 150,
        color: Palette.toastColor,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    late final _itemWidth =
        MediaQuery.of(context).size.width * _controller.viewportFraction;
    List<Widget> _pages = buildPages(context);
    return SafeArea(
      child: Container(
        width: _itemWidth,
        height: 200,
        child: PageView.builder(
          itemCount: _pages.length,
          controller: _controller,
          itemBuilder: (BuildContext context, int index) {
            return _pages[index];
          },
        ),
      ),
    );
  }
}
