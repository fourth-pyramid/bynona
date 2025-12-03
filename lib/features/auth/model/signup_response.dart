class SignupResponse {
  SignupResponse({required this.success, required this.message});

  factory SignupResponse.fromJson(Map<String, dynamic> json) => SignupResponse(
    success: json['success'] ?? false,
    message: json['message'] ?? '',
  );
  final bool success;
  final String message;
}
