class OtpResponse {
  OtpResponse({required this.success, required this.message, this.token});

  factory OtpResponse.fromJson(Map<String, dynamic> json) => OtpResponse(
    success: json['success'] ?? false,
    message: json['message'] ?? '',
    token: json['reset_token'] ?? '',
  );
  final bool success;
  final String message;
  final String? token;
}
