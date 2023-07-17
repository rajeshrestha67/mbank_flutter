import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/DefaultToolBar.dart';

import '../../configs/Strings.dart';

class SelectBranchView extends StatefulWidget {
  const SelectBranchView({Key? key}) : super(key: key);

  @override
  State<SelectBranchView> createState() => _SelectBranchViewState();
}

class _SelectBranchViewState extends State<SelectBranchView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              DefaultToolBar(titleName: "Select Branch",),
              SizedBox(
                height: 10,
              ),
              searchView(),
              SizedBox(
                height: 10,
              ),
              mainView(),
            ],
          ),
        ),
      ),
    );
  }
  Widget searchView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 50,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Palette.liteGrey),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle:
                      TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: "OpenSans",
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: Strings.search),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget mainView(){
    return Expanded(
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: 5,
          itemBuilder: (BuildContext context,int index){
        return Container(
          height: 30,
          child: Text("data"),
        );

      }
      ),
    );
  }
}
