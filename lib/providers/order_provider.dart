import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/order_model.dart';
import 'package:hellobajar/data/repositories/order_repository.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _repository;
  OrderProvider({OrderRepository? repository}) : _repository = repository ?? OrderRepository();

  bool _loading = false;
  String? _error;
  List<OrderModel> _orders = [];
  OrderModel? _orderDetail;

  // Getters
  bool get loading => _loading;
  String? get error => _error;
  List<OrderModel> get orders => _orders;
  OrderModel? get orderDetail => _orderDetail;

  // Private helper to set loading state
  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  
  Future<void> loadOrders() async {
    _setLoading(true);
    try {
      _orders = await _repository.getOrders();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadOrderDetail(int id) async {
    _setLoading(true);
    try {
      _orderDetail = await _repository.getOrderDetail(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearOrderDetail() {
    _orderDetail = null;
    notifyListeners();
  }
}