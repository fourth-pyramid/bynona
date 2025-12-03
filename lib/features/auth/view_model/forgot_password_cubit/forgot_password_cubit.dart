import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repo/otp_repo.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit({required this.otpRepo})
    : super(const ForgotPasswordState());

  final OtpRepo otpRepo;

  Future<void> sendEmail(String email) async {
    emit(state.copyWith(status: ForgotPasswordStatus.loading, email: email));

    final response = await otpRepo.sendEmailForForgetPassword(email: email);

    emit(
      state.copyWith(
        status: response.success
            ? ForgotPasswordStatus.success
            : ForgotPasswordStatus.failure,
        message: response.message,
      ),
    );
  }
}
