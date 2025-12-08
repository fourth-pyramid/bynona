import 'data.dart';

class RecentlyItemResponse {
  RecentlyItemResponse({this.success, this.message, this.data});

  factory RecentlyItemResponse.fromMap(Map<String, dynamic> map) {
    final dataMap = map['data'] as Map<String, dynamic>?;
    return RecentlyItemResponse(
      success: map['success'] as bool?,
      message: map['message'] as String?,
      data: dataMap == null ? null : Data.fromJson(dataMap),
    );
  }
  bool? success;
  String? message;
  Data? data;

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data?.toJson(),
  };
}
