import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/vendor_list_model.dart';

class VendorRepository {
  final Dio _dio = DioClient().dio;

  Future<List<VendorModel>> getVendors() async {
    try {
      final res = await _dio.get(ApiConstants.vendors);
      final data = JsonUtils.toMap(res.data);
      final list = JsonUtils.toList(data['vendors']);
      return list
          .map((e) => VendorModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      throw Exception('Error fetching vendors: $e');
    }
  }
}