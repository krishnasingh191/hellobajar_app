import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';

class AuthRepository {
  final Dio _dio = DioClient().dio;

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final res = await _dio.post(
      ApiConstants.register,
      data: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
      },
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    final res = await _dio.post(
      ApiConstants.verifyOtp,
      data: {'email': email, 'otp_code': otpCode},
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final res = await _dio.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> forgotPassword({required String email}) async {
    final res = await _dio.post(
      ApiConstants.forgotPassword,
      data: {'email': email},
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> verifyResetOtp({
    required String email,
    required String otpCode,
  }) async {
    final res = await _dio.post(
      ApiConstants.verifyResetOtp,
      data: {'email': email, 'otp_code': otpCode},
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> resendOtp({required String email}) async {
    final res = await _dio.post(
      ApiConstants.resendOtp,
      data: {'email': email},
    );
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> resetPassword({
    required String newPassword,
    required String confirmPassword,
    String? accessTokenOverride,
  }) async {
    final res = await _dio.post(
      ApiConstants.resetPassword,
      data: {
        'new_password': newPassword,
        'confirm_password': confirmPassword,
      },
      options: accessTokenOverride != null
          ? Options(headers: {'Authorization': 'Bearer $accessTokenOverride'})
          : null,
    );
    return JsonUtils.toMap(res.data);
  }
}


