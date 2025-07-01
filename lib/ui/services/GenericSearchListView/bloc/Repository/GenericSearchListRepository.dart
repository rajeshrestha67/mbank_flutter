import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGenericPojo.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';

class GenericSearchListRepository<T> {
  final NetworkService networkService;
  final T Function(Map<String, dynamic>) fromJson; // Function to convert JSON to T

  GenericSearchListRepository({required this.networkService, required this.fromJson});

  /*
  khanepani counters,
  Nea counters
   */
  Future<List<T>> fetchList(String apiEndpoint,Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(
       apiEndpoint, //
        params, // Query parameters
        null, // Headers
      );

      // Convert response to List<T>
      final List<dynamic> data = response['details'];
      return data.map((item) => fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch list: $e');
    }
  }


  /*
   * Nea counters
   */
 /* Future<List<T>> fetchNeaCounterList() async {
    try {
      final response = await networkService.get(
        ApiConstants.neaCounters, //
        null, // Query parameters
        null, // Headers
      );

      // Convert response to List<T>
      final List<dynamic> data = response['details'];
      return data.map((item) => fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch list: $e');
    }
  }*/

  Future<List<T>> monthFetchList() async {
    try {
      final List<Map<String, dynamic>> data = await SelectMonthModelPojo.getMonthAsJson();
      return data.map((item) => fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch list: $e');
    }
  }

}
