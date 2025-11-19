import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/order_model.dart';

class OrderRepository {
  final Dio _dio = DioClient().dio;

  Future<List<OrderModel>> getOrders() async {
    final res = await _dio.get(ApiConstants.orders);
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['orders'] ?? data['orders']);
    return list.map((e) => OrderModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<OrderModel> getOrderDetail(int id) async {
    final res = await _dio.get(ApiConstants.orderDetail(id));
    final data = JsonUtils.toMap(res.data);
    final obj = JsonUtils.toMap(data['data']?['order'] ?? data['order']);
    return OrderModel.fromJson(obj);
  }
}

