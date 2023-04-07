import 'dart:ffi';

class ApiConstants {

  final bool isDeveloperMode = false;
  final String liveClient = "2TGVTB53GC";
  final String liveSecret = "118707";
  final String liveUrl = "https://www.mbank.com.np/";

  final String testClient = "VBMRDWEVFV";
  final String testSecret = "199204";
  final String testUrl = "http://172.16.55.3:9091/";

  static String baseUrl = "";

  ApiConstants(){
    if(isDeveloperMode){
      baseUrl = testUrl;
    }else{
      baseUrl = liveUrl;
    }
  }

  static const String bannerImage = "get/bannerimage";


}
