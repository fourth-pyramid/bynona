import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../notification/service/push_notification_service.dart';
import '../../repo/login_repo.dart';
import '../../service/login_service.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.loginRepo}) : super(const LoginState());

  final LoginRepo loginRepo;

  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(status: LoginStatus.loading));

    try {
      final response = await loginRepo.login(email: email, password: password);
      await PushNotificationService.sendTokenToBackend();

      emit(state.copyWith(status: LoginStatus.success, data: response));
    } on EmailNotVerifiedException catch (e) {
      emit(
        state.copyWith(status: LoginStatus.emailNotVerified, error: e.message),
      );
    } catch (e) {
      emit(state.copyWith(status: LoginStatus.failure, error: e.toString()));
    }
  }
}
