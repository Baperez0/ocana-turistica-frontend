import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/entities/user.dart';
import '../../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<(User, String)> login(String email, String password);

  Future<(User, String)> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phone,
  });

  Future<User> getCurrentUser();

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  AuthRemoteDataSourceImpl(this.apiClient, {SharedPreferences? sharedPreferences})
      : sharedPreferences = sharedPreferences ?? SharedPreferences.getInstance() as SharedPreferences;

  @override
  Future<(User, String)> login(String email, String password) async {
    final response = await apiClient.login({
      'email': email,
      'password': password,
    });

    final data = response.data as Map<String, dynamic>;
    final token = data['token'] as String;
    final userModel = UserModel.fromJson(data['user']);

    await sharedPreferences.setString('auth_token', token);

    return (userModel, token);
  }

  @override
  Future<(User, String)> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phone,
  }) async {
    final response = await apiClient.register({
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      if (phone != null) 'phone': phone,
    });

    final data = response.data as Map<String, dynamic>;
    final token = data['token'] as String;
    final userModel = UserModel.fromJson(data['user']);

    await sharedPreferences.setString('auth_token', token);

    return (userModel, token);
  }

  @override
  Future<User> getCurrentUser() async {
    final response = await apiClient.getCurrentUser();
    final data = response.data as Map<String, dynamic>;
    return UserModel.fromJson(data);
  }

  @override
  Future<void> logout() async {
    await sharedPreferences.remove('auth_token');
  }
}
