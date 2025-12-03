import '../model/otp_response.dart';
import '../service/otp_service.dart';

class OtpRepo {
  OtpRepo({required this.otpService});
  final OtpService otpService;

  Future<OtpResponse> resendOtp({required String email}) async =>
      await otpService.resendOtp(email: email);

  Future<OtpResponse> verifyOtp({
    required String email,
    required String otp,
  }) async => await otpService.verifyOtp(email: email, otp: otp);

  Future<OtpResponse> sendEmailForForgetPassword({
    required String email,
  }) async => await otpService.sendEmailForForgetPassword(email: email);

  Future<OtpResponse> sendCodeForForgetPassword({
    required String email,
    required String otp,
  }) async =>
      await otpService.sendCodeForForgetPassword(email: email, otp: otp);

  Future<OtpResponse> resendOtpForForgetPassword({
    required String email,
  }) async => await otpService.resendOtpForForgetPassword(email: email);
}
