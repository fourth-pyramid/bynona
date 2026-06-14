import 'package:bynona/features/profile/model/contact_model.dart';
import 'package:bynona/features/profile/repo/contact_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'contact_state.dart';

class ContactCubit extends Cubit<ContactState> {
  ContactCubit(this.contactRepo) : super(ContactInitial());
  final ContactRepo contactRepo;

  Future<void> getContactInfo() async {
    emit(ContactLoading());
    final result = await contactRepo.getContactInfo();
    result.fold(
      (error) => emit(ContactError(error)),
      (contact) => emit(ContactLoaded(contact)),
    );
  }
}
