import '../../../core/service/cache_helper.dart';
import '../../auth/model/user.dart';
import '../../../core/service/dio_helper.dart';
import '../model/profile_update_response.dart';

class ProfileService {
  Future<ProfileUpdateResponse> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? oldPassword,
    String? password,
    String? confirmPassword,
  }) async {
    /// نجيب الداتا القديمة من الكاش
    CacheHelper.getUser();

    final Map<String, dynamic> data = {};

    /// فقط الحقول اللي اتغيرت تتبعت
    if (firstName != null) data['first_name'] = firstName;
    if (lastName != null) data['last_name'] = lastName;
    if (email != null) data['email'] = email;
    if (phone != null) data['phone'] = phone;

    /// لو المستخدم بيغير باسورد
    if (password != null && password.isNotEmpty) {
      data['current_password'] = oldPassword;
      data['password'] = password;
      data['password_confirmation'] = confirmPassword;
    }

    try {
      final response = await DioHelper.postData(
        url: 'update-profile',
        data: data,
      );

      return ProfileUpdateResponse.fromJson(response.data);
    } catch (e) {
      return ProfileUpdateResponse(success: false, message: e.toString());
    }
  }

  Future<User?> getProfile() async => CacheHelper.getUser();
}
