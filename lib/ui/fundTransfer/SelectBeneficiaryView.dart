import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../configs/Palette.dart';


class SelectBeneficiaryView extends StatelessWidget {
  bool showBeneficiaryView=false;

  SelectBeneficiaryView({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {

        },
        child: Icon(Icons.add,),
        foregroundColor:Palette.white,
      ),
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              const AppToolbarView(titleName: 'Select Beneficiary',),

              mainCardView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainCardView() {
    return Expanded(
        child: SingleChildScrollView(
          child: Column(
            children: [
              cardView(),

            ],
          ),
        ));
  }
  Widget cardView(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8))
        ),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            showBeneficiaryListView(),
            showAddBeneficiaryView(),
            




          ],
        ),
      ),);
  }

  Widget showBeneficiaryListView(){
    return Visibility(
      visible: showBeneficiaryView,
      child: Column(
        children: [
          searchView(),
          const SizedBox(
            height: 10,
          ),
          beneficiaryListView(),
        ],
      ),
    );

  }
  Widget beneficiaryListView(){
    return ListView.builder(
        shrinkWrap: true,
        itemCount: 6,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context,int index){
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: Palette.ltGrey
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("data"),
                    Text("data"),
                    Text("data"),
                    Text("data"),
                  ],
                ),
              ),
            ),
          );

      });
  }
  Widget searchView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 35,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Palette.ltGrey
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              Icon(Icons.search_outlined,color: Palette.primaryColor,size: 20,),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle: TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle:  TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: "OpenSans",
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: 'Search Name and Account Number'
                  ),

                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget showAddBeneficiaryView(){
    return Column(
      children: [

      ],
    );
  }
}
