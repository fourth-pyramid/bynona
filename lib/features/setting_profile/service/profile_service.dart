import '../../../core/service/cache_helper.dart';
import '../../auth/model/user_model.dart';
import '../../../core/service/dio_helper.dart';
import '../model/update_profile_model.dart';

class ProfileService {
  Future<UpdateProfileResponse> updateProfile({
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

      return UpdateProfileResponse.fromJson(response.data);
    } catch (e) {
      return UpdateProfileResponse(success: false, message: e.toString());
    }
  }

  Future<UserModel?> getProfile() async => CacheHelper.getUser();
}
