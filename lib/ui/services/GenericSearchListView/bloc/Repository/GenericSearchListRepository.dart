import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';


class GenericSearchListRepository<T> {
  final NetworkService networkService;
  final T Function(Map<String, dynamic>) fromJson; // Function to convert JSON to T

  GenericSearchListRepository({required this.networkService, required this.fromJson});

  Future<List<T>> fetchList() async {
    try {
      final response = await networkService.get(
        ApiConstants.getKhanepaniCounter, //
        null, // Query parameters
        null, // Headers
      );

      // Convert response to List<T>
      final List<dynamic> data = response['details'];
      return data.map((item) => fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch list: $e');
    }
  }
  Future<List<T>> monthFetchList() async {
    try {
      final List<Map<String, dynamic>> data = await SelectMonthModelPojo.getMonthAsJson();
      return data.map((item) => fromJson(item)).toList();
    } catch (e) {
      throw Exception('Failed to fetch list: $e');
    }
  }
}