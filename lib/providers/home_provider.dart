import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/category_model.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/product_model.dart';
import 'package:hellobajar/data/repositories/product_repository.dart';

class HomeProvider extends ChangeNotifier {
  final ProductRepository _repository;
  HomeProvider({ProductRepository? repository}) : _repository = repository ?? ProductRepository();

  bool loading = false;
  String? error;

  List<String> sliders = [];
  List<CategoryModel> categories = [];
  List<ProductModel> featuredProducts = [];
  List<ProductModel> bestOffersProducts = [];

  Future<void> loadHome() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final home = await _repository.fetchHome();
      
      final slidersList = JsonUtils.toList(home['sliders']);
      sliders = slidersList.map((e) => e['image']?.toString() ?? '').where((e) => e.isNotEmpty).toList();

      final categoriesList = JsonUtils.toList(home['categories']);
      categories = categoriesList.map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e))).toList();

      final featuredList = JsonUtils.toList(home['featured_products']);
      featuredProducts = featuredList.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();

      final offersList = JsonUtils.toList(home['best_offers_products']);
      bestOffersProducts = offersList.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (e) {
      error = e.toString();
      if (kDebugMode) {
        print('Error loading home: $e');
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}