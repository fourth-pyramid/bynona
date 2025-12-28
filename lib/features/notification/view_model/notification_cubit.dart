import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/notification_repo.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit(this._repo) : super(NotificationInitial());
  final NotificationRepo _repo;

  Future<void> getNotifications() async {
    emit(NotificationLoading());
    try {
      final notifications = await _repo.getNotifications();
      emit(NotificationSuccess(notifications));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }
}
