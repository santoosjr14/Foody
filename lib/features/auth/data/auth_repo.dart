import 'package:foody2/core/network/api_service.dart';
import 'package:foody2/core/utils/pref_helper.dart';
import 'package:foody2/features/auth/data/user_model.dart';

class AuthRepo {
  ApiService apiService = ApiService();

  ///Login
  Future<UserModel> login(String email, String password) async {
    final response = await apiService.post(
      endpoint: '/login',
      data: {"email": email, "password": password},
    );
    final user = UserModel.fromJson(response["data"]);
    if (user.token != null && user.token!.isNotEmpty) {
      await PrefHelper.saveToken(user.token!);
    }
    return user;
  }

  /// register
  Future<UserModel> register(String name, String email, String password) async {
    final response = await apiService.post(
      endpoint: '/register',
      data: {"name": name, "email": email, "password": password},
    );
    final user = UserModel.fromJson(response["data"]);
    if (user.token != null && user.token!.isNotEmpty) {
      await PrefHelper.saveToken(user.token!);
    }
    return user;
  }

  /// GET profile

  /// Update profile

  /// Logout
}
