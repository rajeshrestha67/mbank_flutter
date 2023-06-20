import 'package:flutter/cupertino.dart';


class Patterns{
  static const String mobile=r'(^[9]([8|6|7][0|1]|[8|7][2|4|5]|[8][6|8])[0-9]{7}$)';

   static const String cdma = r'(^[9][7][4][1|4][0-9]{6}$)';
   static const String cdmaPostpaid = r'(^[9][7][5][1|4][0-9]{6}$)';

   static String ntcPrepaid = r'(^[9][8]([4|6]|[7|2|9][4])[0-9]{7}$)';
   static String ntcPostpaid = r'(^[9][8][5][0-9]{7}$)';
   static String nCell = r'(^[9][8][0|1|2][0-9]{7}$)';
   static String utl = r'(^[9][7][2][0-9]{7}$)';
   static String hello = r'(^[9][6][3][0-9]{7}$)';
   static String smartCell = r'(^[9](([6][1|2])|[8][8])[0-9]{7}$)';

   static String ntLandLine = r'(^[0]([0-9]{8})$)';
}