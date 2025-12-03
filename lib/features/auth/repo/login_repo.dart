import '../model/login_response.dart';
import '../service/login_service.dart';

class LoginRepo {
  LoginRepo({required this.loginService});
  final LoginService loginService;

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await loginService.login(email: email, password: password);

    if (response.success &&
        response.token != null &&
        response.refreshToken != null) {
      await loginService.saveTokens(
        accessToken: response.token!,
        refreshToken: response.refreshToken,
      );
    }

    return response;
  }
}
