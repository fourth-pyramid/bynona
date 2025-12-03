import 'user_model.dart';

class LoginResponse {
  LoginResponse({
    required this.status,
    required this.message,
    this.user,
    this.token,
    this.refreshToken,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    status: json['status']?.toString() ?? '',
    message: json['message']?.toString() ?? '',
    user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    token: json['token']?.toString(),
    refreshToken: json['refresh_token']?.toString(),
  );
  final String status;
  final String message;
  final UserModel? user;
  final String? token;
  final String? refreshToken;

  bool get success => status.toLowerCase() == "success";

  bool get isVerified => user?.isVerified ?? false;
}
