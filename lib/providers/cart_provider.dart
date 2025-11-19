import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/cart_item_model.dart';
import 'package:hellobajar/data/repositories/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository _repository;
  CartProvider({CartRepository? repository}) : _repository = repository ?? CartRepository();

  bool _loading = false;
  String? _error;
  List<CartItemModel> _items = [];

  // Getters
  bool get loading => _loading;
  String? get error => _error;
  List<CartItemModel> get items => _items;
  double get total => _items.fold(0.0, (sum, item) => sum + item.total);

  // Private helper to set loading state
  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> loadCart() async {
    _setLoading(true);
    try {
      _items = await _repository.getCart();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> addItem(int productId, int quantity) async {
    _setLoading(true);
    try {
      final res = await _repository.addToCart(productId: productId, quantity: quantity);
      final success = res['success'] == true || res['status'] == 'success';
      if (success) {
        await loadCart();
        _error = null;
        return true;
      } else {
        _error = res['error']?.toString() ?? res['message']?.toString() ?? 'Failed to add item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateItem(int cartItemId, int quantity) async {
    _setLoading(true);
    try {
      final res = await _repository.updateCart(cartItemId: cartItemId, quantity: quantity);
      final success = res['success'] == true || res['status'] == 'success';
      if (success) {
        await loadCart();
        _error = null;
        return true;
      } else {
        _error = res['error']?.toString() ?? res['message']?.toString() ?? 'Failed to update item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> removeItem(int cartItemId) async {
    _setLoading(true);
    try {
      final res = await _repository.removeFromCart(cartItemId: cartItemId);
      final success = res['success'] == true || res['status'] == 'success';
      if (success) {
        await loadCart();
        _error = null;
        return true;
      } else {
        _error = res['error']?.toString() ?? res['message']?.toString() ?? 'Failed to remove item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}