import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/contact_model.dart';
import '../repo/contact_repo.dart';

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
