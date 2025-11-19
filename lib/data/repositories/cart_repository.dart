import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/cart_item_model.dart';

class CartRepository {
  final Dio _dio = DioClient().dio;

  Future<List<CartItemModel>> getCart() async {
    final res = await _dio.get(ApiConstants.cart);
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['items'] ?? data['items']);
    return list.map((e) => CartItemModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<Map<String, dynamic>> addToCart({
    required int productId,
    required int quantity,
  }) async {
    final res = await _dio.post(ApiConstants.cartAdd, data: {
      'product_id': productId,
      'quantity': quantity,
    });
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> updateCart({
    required int cartItemId,
    int? quantity,
  }) async {
    final body = {'cart_item_id': cartItemId};
    if (quantity != null) body['quantity'] = quantity;
    final res = await _dio.post(ApiConstants.cartUpdate, data: body);
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> removeFromCart({
    required int cartItemId,
  }) async {
    final res = await _dio.post(ApiConstants.cartRemove, data: {
      'cart_item_id': cartItemId,
    });
    return JsonUtils.toMap(res.data);
  }
}


