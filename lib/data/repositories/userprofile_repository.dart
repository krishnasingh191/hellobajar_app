import 'package:dio/dio.dart';
import 'package:hellobajar/core/constants/api_constants.dart';
import 'package:hellobajar/core/network/dio_client.dart';
import 'package:hellobajar/core/utils/json_utils.dart';
import 'package:hellobajar/data/models/user_model.dart';

class UserprofileRepository {
  final Dio _dio = DioClient().dio;

  Future<UserModel> getProfile() async {
    final res = await _dio.get(ApiConstants.profile);
    final data = JsonUtils.toMap(res.data);
    final obj = JsonUtils.toMap(data['data']?['user'] ?? data['user']);
    return UserModel.fromJson(obj);
  }

  Future<Map<String, dynamic>> editProfile(Map<String, dynamic> body) async {
    final res = await _dio.post(ApiConstants.editProfile, data: body);
    return JsonUtils.toMap(res.data);
  }

  Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final res = await _dio.post(ApiConstants.changePassword, data: {
      'current_password': currentPassword,
      'new_password': newPassword,
    });
    return JsonUtils.toMap(res.data);
  }
}

