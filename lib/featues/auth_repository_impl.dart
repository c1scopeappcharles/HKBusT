import 'package:get_it/get_it.dart';
import '../../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final dynamic _apiClient = GetIt.I<ApiClient>(instanceName: 'auth');

  @override
  Future<String> login(String email, String password) async {
    // 模擬 API call
    await Future.delayed(const Duration(seconds: 1));
    return 'token_$email';
  }
}
