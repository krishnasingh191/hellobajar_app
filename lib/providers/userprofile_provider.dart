import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/user_model.dart';
import 'package:hellobajar/data/repositories/userprofile_repository.dart';
import 'package:hellobajar/data/services/storage_service.dart';

class UserProfileProvider extends ChangeNotifier {
  final UserprofileRepository _repository;
  final StorageService _storage;

  UserProfileProvider({
    UserprofileRepository? repository,
    StorageService? storage,
  })  : _repository = repository ?? UserprofileRepository(),
        _storage = storage ?? StorageService();

  UserModel? _profile;
  bool _loading = false;
  String? _error;

  UserModel? get profile => _profile;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> loadProfile() async {
    _setLoading(true);
    try {
      _profile = await _repository.getProfile();
      await _storage.saveUser(_profile!);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> editProfile(Map<String, dynamic> body) async {
    _setLoading(true);
    try {
      final response = await _repository.editProfile(body);
      if (response['success'] == true) {
        await loadProfile();
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response['error']?.toString() ?? response['message']?.toString();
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

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _setLoading(true);
    try {
      final response = await _repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      if (response['success'] == true) {
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response['error']?.toString() ?? response['message']?.toString();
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

  void _setLoading(bool val) {
    _loading = val;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}