import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/product_model.dart';
import 'package:hellobajar/data/models/category_model.dart';

class ProductRepository {
  final Dio _dio = DioClient().dio;

  Future<Map<String, dynamic>> fetchHome() async {
    final res = await _dio.get(ApiConstants.home);
    return JsonUtils.toMap(res.data);
  }

  Future<List<ProductModel>> fetchNewArrivals() async {
    final res = await _dio.get(ApiConstants.newArrivals);
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['products'] ?? data['products']);
    return list.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<List<ProductModel>> fetchAllCollections() async {
    final res = await _dio.get(ApiConstants.allCollections);
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['products'] ?? data['products']);
    return list.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<List<ProductModel>> searchProducts({
    String? categoryName,
    String? brandName,
    double? minPrice,
    double? maxPrice,
  }) async {
    final params = <String, dynamic>{};
    if (categoryName != null && categoryName.isNotEmpty) {
      params['category_name'] = categoryName;
    }
    if (brandName != null && brandName.isNotEmpty) {
      params['brand_name'] = brandName;
    }
    if (minPrice != null) params['min_price'] = minPrice;
    if (maxPrice != null) params['max_price'] = maxPrice;
    final res = await _dio.get(ApiConstants.searchProducts, queryParameters: params);
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['products'] ?? data['products']);
    return list.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<ProductModel> fetchProductDetail(int id) async {
    final res = await _dio.get(ApiConstants.productDetail(id));
    final data = JsonUtils.toMap(res.data);
    final obj = JsonUtils.toMap(data['data']?['product'] ?? data['product']);
    return ProductModel.fromJson(obj);
  }

  Future<List<ProductModel>> fetchCategoryProducts(int id) async {
    final res = await _dio.get(ApiConstants.categoryProducts(id));
    final data = JsonUtils.toMap(res.data);
    final list = JsonUtils.toList(data['data']?['products'] ?? data['products']);
    return list.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<List<CategoryModel>> fetchCategoriesFromHome(Map<String, dynamic> homeData) async {
    final list = JsonUtils.toList(homeData['data']?['categories'] ?? homeData['categories']);
    return list.map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}

