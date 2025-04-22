import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentView.dart';

class RecentItemView extends StatelessWidget {
  const RecentItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Container(
        height: 75,
        margin: const EdgeInsets.only(
            left: 10.0, right: 10.0, top: 5, bottom: 5),
        decoration: getCircularEdgeWhiteBg(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(clipBehavior: Clip.none, children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Palette.primaryColor
                      .withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset(
                    'assets/images/profile_img.jpeg',
                    height: 20,
                    width: 20,
                  ),
                ),
              ),
              Positioned(
                left: 35,
                top: 35,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    borderRadius:
                    const BorderRadius.all(
                        Radius.circular(8)),
                    color: transaction
                        ? Palette.success
                        : Palette.failed,
                  ),
                  child: Center(
                    child: Icon(
                      transaction
                          ? Icons.check
                          : Icons.close,
                      color: Palette.white,
                      size: 10,
                    ),
                  ),
                ),
              ),
            ]),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .smartCell,
                    style: TextStyle(
                      color: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .color,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      fontFamily: Strings.fontFamily,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    AppLocalizations.of(context)!
                        .customerNumberTest,
                    style: TextStyle(
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .color,
                        fontSize: 12,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.normal),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    AppLocalizations.of(context)!
                        .dateTest,
                    style: TextStyle(
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .color,
                        fontSize: 12,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.normal),
                  ),
                  const Expanded(
                    child: SizedBox(
                      height: 5,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: Padding(
                padding:
                const EdgeInsets.only(right: 8.0),
                child: Text(
                  '20.0 Cancelled with Refund',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                      color: transaction
                          ? Palette.success
                          : Palette.failed,
                      fontSize: 12,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
