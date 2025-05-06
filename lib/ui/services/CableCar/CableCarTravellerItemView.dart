import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponseDataValues.dart';

class CableCarTravellerItemView extends StatefulWidget {
  final CableCarResponseDataValues traveller;
  final ValueChanged<int> onCountChanged;
  const CableCarTravellerItemView({super.key, required this.traveller,required this.onCountChanged});

  @override
  State<CableCarTravellerItemView> createState() => _CableCarTravellerItemViewState();
}

class _CableCarTravellerItemViewState extends State<CableCarTravellerItemView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(halfPadding),
      // decoration: BoxDecoration(
      //     color: Colors.grey[100],
      //     borderRadius: BorderRadius.circular(8),
      //     border: Border.all(
      //       color: Colors.black,
      //       width: 0.5,
      //     )
      // ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.traveller.passengerType ?? "",
                  style: regularTextStyle(Palette.black, false),
                ),
                Text("${context.localizations.npr} ${widget.traveller.price.toString()}",
                  style: regularTextStyle(Palette.black, false),
                ),
              ],
            ),
          ),
          SizedBox(width: smallPadding,),
          Container(
            // width: 120,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(5),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: (){
                    if ((widget.traveller.count ?? 0) > 0) {
                      widget.onCountChanged((widget.traveller.count ?? 0) - 1);
                    }
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Palette.grey,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    padding: EdgeInsets.all(8),
                    child: Center(child: Text("-",style: regularTextStyle(Palette.white, false)),),
                  ),
                ),
                const SizedBox(width: halfPadding),
                Container(
                  width: 20,
                  child: Center(
                    child: Text(
                      widget.traveller.count.toString(),
                      style:regularTextStyle(Palette.black, true),
                    ),
                  ),
                ),
                const SizedBox(width: halfPadding),
                GestureDetector(
                  onTap: (){
                    widget.onCountChanged((widget.traveller.count ?? 0) + 1);
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Palette.primaryColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    padding: EdgeInsets.all(8),
                    child: Center(child: Text("+",style: regularTextStyle(Palette.white, false)),),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
