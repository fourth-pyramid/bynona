import '../../auth/model/user_model.dart';

class UpdateProfileResponse {
  UpdateProfileResponse({this.success, this.message, this.data});

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) =>
      UpdateProfileResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] != null ? UserModel.fromJson(json['data']) : null,
      );

  final bool? success;
  final String? message;
  final UserModel? data;
}
