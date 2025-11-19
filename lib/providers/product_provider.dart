
import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/product_model.dart';
// import 'package:hellobajar/data/models/category_model.dart';
import 'package:hellobajar/data/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _repository;
  ProductProvider({ProductRepository? repository}) : _repository = repository ?? ProductRepository();

  bool _loading = false;
  String? _error;
  ProductModel? _product;
  List<ProductModel> _products = [];
  // Map<String, dynamic> _homeData = {};
  // List<CategoryModel> _categories = [];

  ProductModel? get product => _product;
  List<ProductModel> get products => _products;
  bool get loading => _loading;
  String? get error => _error;
  // Map<String, dynamic> get homeData => _homeData;
  // List<CategoryModel> get categories => _categories;

  // Future<void> loadHome() async {
  //   _setLoading(true);
  //   try {
  //     _homeData = await _repository.fetchHome();
  //     _categories = await _repository.fetchCategoriesFromHome(_homeData);
  //     _error = null;
  //     notifyListeners();
  //   } catch (e) {
  //     _error = e.toString();
  //     notifyListeners();
  //   } finally {
  //     _setLoading(false);
  //   }
  // }

  Future<void> loadNewArrivals() async {
    _setLoading(true);
    try {
      _products = await _repository.fetchNewArrivals();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAllCollections() async {
    _setLoading(true);
    try {
      _products = await _repository.fetchAllCollections();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadProductDetails(int id) async {
    _setLoading(true);
    try {
      _product = await _repository.fetchProductDetail(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadCategoryProducts(int id) async {
    _setLoading(true);
    try {
      _products = await _repository.fetchCategoryProducts(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> searchProducts({
    String? categoryName,
    String? brandName,
    double? minPrice,
    double? maxPrice,
  }) async {
    _setLoading(true);
    try {
      _products = await _repository.searchProducts(
        categoryName: categoryName,
        brandName: brandName,
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
