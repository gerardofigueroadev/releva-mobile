import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';
import '../data/auth_repository.dart';

class AuthUser {
  final int id;
  final String name;
  final String email;
  final String role;
  final int empresaId;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.empresaId,
  });

  factory AuthUser.fromMap(Map<String, dynamic> map) => AuthUser(
        id: map['id'] as int,
        name: map['name'] as String,
        email: map['email'] as String,
        role: map['role'] as String,
        empresaId: map['empresaId'] as int,
      );
}

class AuthNotifier extends Notifier<AuthUser?> {
  final _repo = AuthRepository();

  @override
  AuthUser? build() {
    _loadFromStorage();
    return null;
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final id = prefs.getInt('user_id');
    final name = prefs.getString('user_name');
    final email = prefs.getString('user_email');
    final role = prefs.getString('user_role');
    final empresaId = prefs.getInt('user_empresa_id');

    if (token != null && id != null && name != null && email != null && role != null && empresaId != null) {
      ApiClient.instance.setAuthToken(token);
      state = AuthUser(id: id, name: name, email: email, role: role, empresaId: empresaId);
    }
  }

  Future<void> login(String email, String password) async {
    final data = await _repo.login(email, password);
    final token = data['accessToken'] as String;
    final userData = data['user'] as Map<String, dynamic>;
    final user = AuthUser.fromMap(userData);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
    await prefs.setInt('user_id', user.id);
    await prefs.setString('user_name', user.name);
    await prefs.setString('user_email', user.email);
    await prefs.setString('user_role', user.role);
    await prefs.setInt('user_empresa_id', user.empresaId);

    ApiClient.instance.setAuthToken(token);
    state = user;
  }

  Future<void> logout() async {
    await _repo.logout();
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove('access_token'),
      prefs.remove('user_id'),
      prefs.remove('user_name'),
      prefs.remove('user_email'),
      prefs.remove('user_role'),
      prefs.remove('user_empresa_id'),
    ]);
    ApiClient.instance.clearAuthToken();
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthUser?>(AuthNotifier.new);
