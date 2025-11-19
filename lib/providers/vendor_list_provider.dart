import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/vendor_list_model.dart';
import 'package:hellobajar/data/repositories/vendor_repository.dart';

class VendorProvider extends ChangeNotifier {
  final VendorRepository _repository;
  
  VendorProvider({VendorRepository? repository})
      : _repository = repository ?? VendorRepository();

  List<VendorModel> _vendors = [];
  bool _loading = false;
  String? _error;

  // Getters
  List<VendorModel> get vendors => _vendors;
  bool get loading => _loading;
  String? get error => _error;

  // Private helper to set loading state
  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> loadVendors() async {
    _setLoading(true);
    try {
      _vendors = await _repository.getVendors();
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
}