import 'package:flutter/foundation.dart';
import 'package:hellobajar/data/models/user_model.dart';
import 'package:hellobajar/data/repositories/auth_repository.dart';
import 'package:hellobajar/data/services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository;
  final StorageService _storage;

  AuthProvider({
    AuthRepository? authRepository,
    StorageService? storage,
  })  : _authRepository = authRepository ?? AuthRepository(),
        _storage = storage ?? StorageService();

  UserModel? _user;
  bool _isAuthenticated = false;
  bool _loading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isAuthenticated => _isAuthenticated;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> checkAuthStatus() async {
    final loggedIn = await _storage.isLoggedIn();
    _isAuthenticated = loggedIn;
    if (loggedIn) {
      try {
        final token = await _storage.getAccessToken();
        if (token != null) {
          _user = await _storage.getUser();
        }
      } catch (_) {
        // Ignore profile fetch failures, keep token state.
      }
    }
    notifyListeners();
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    try {
      final response = await _authRepository.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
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

  Future<bool> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    _setLoading(true);
    try {
      final response = await _authRepository.verifyOtp(
        email: email,
        otpCode: otpCode,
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

  Future<bool> resendOtp({required String email}) async {
    _setLoading(true);
    try {
      final response = await _authRepository.resendOtp(email: email);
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

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      final response = await _authRepository.login(email: email, password: password);
      if (response['success'] == true) {
        final access = response['access']?.toString() ?? '';
        final refresh = response['refresh']?.toString() ?? '';
        await _storage.saveTokens(access, refresh);
        if (response['user'] is Map) {
          _user = UserModel.fromJson(Map<String, dynamic>.from(response['user'] as Map));
          await _storage.saveUser(_user!);
        }
        _isAuthenticated = true;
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

  Future<bool> forgotPassword({required String email}) async {
    _setLoading(true);
    try {
      final response = await _authRepository.forgotPassword(email: email);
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

  Future<bool> verifyResetOtp({
    required String email,
    required String otpCode,
  }) async {
    _setLoading(true);
    try {
      final response = await _authRepository.verifyResetOtp(
        email: email,
        otpCode: otpCode,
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

  Future<bool> resetPassword({
    required String newPassword,
    required String confirmPassword,
    String? accessTokenOverride,
  }) async {
    _setLoading(true);
    try {
      final response = await _authRepository.resetPassword(
        newPassword: newPassword,
        confirmPassword: confirmPassword,
        accessTokenOverride: accessTokenOverride,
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

  Future<void> logout() async {
    await _storage.clearTokens();
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  void _setLoading(bool val) {
    _loading = val;
    notifyListeners();
  }
}