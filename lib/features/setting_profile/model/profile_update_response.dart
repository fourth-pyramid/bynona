import '../../auth/model/user.dart';

class ProfileUpdateResponse {
  ProfileUpdateResponse({this.success, this.message, this.data});

  factory ProfileUpdateResponse.fromJson(Map<String, dynamic> json) =>
      ProfileUpdateResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] != null ? User.fromJson(json['data']) : null,
      );

  final bool? success;
  final String? message;
  final User? data;
}
