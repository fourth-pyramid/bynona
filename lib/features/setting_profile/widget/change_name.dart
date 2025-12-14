import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../service/profile_service.dart';
import '../view_model/profile_cubit/profile_cubit.dart';

import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../l10n/app_localizations.dart';

class ChangeName extends StatefulWidget {
  const ChangeName({super.key, this.firstName, this.lastName});
  final String? firstName;
  final String? lastName;

  @override
  State<ChangeName> createState() => _ChangeNameState();
}

class _ChangeNameState extends State<ChangeName> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  final _formKey = GlobalKey<FormState>(); // Declare GlobalKey for Form

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ProfileCubit(ProfileService()),
    child: BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdated) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('تم تغيير الأسم بنجاح')));
          Navigator.pop(context);
        } else if (state is ProfileError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final isLoading = state is ProfileUpdating;
        final localizations = AppLocalizations.of(context)!;
        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(title: const Text('تغيير الأسم')),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 16.toW,
                vertical: 10.toH,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Column(
                      children: [
                        CustomFormField(
                          controller: _firstNameController,
                          hint: localizations.first_name_text,
                          theme: theme,
                          validator: (value) {
                            if (value != null &&
                                value.trim().isEmpty &&
                                _lastNameController.text.trim().isEmpty) {
                              return '${localizations.first_name_text} مطلوب';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.toH),
                        CustomFormField(
                          controller: _lastNameController,
                          hint: localizations.last_name_text,
                          theme: theme,
                          validator: (value) {
                            if (value != null &&
                                value.trim().isEmpty &&
                                _firstNameController.text.trim().isEmpty) {
                              return '${localizations.last_name_text} مطلوب';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.toW),
            child: CustomButton(
              text: isLoading
                  ? const CustomLoadingIndicator()
                  : Text(localizations.save_text),
              onPressed: isLoading
                  ? null
                  : () {
                      if (_formKey.currentState!.validate()) {
                        final newFirstName = _firstNameController.text.trim();
                        final newLastName = _lastNameController.text.trim();

                        final firstNameToSend = newFirstName.isEmpty
                            ? widget.firstName ?? ''
                            : newFirstName;

                        final lastNameToSend = newLastName.isEmpty
                            ? widget.lastName ?? ''
                            : newLastName;

                        if (firstNameToSend == widget.firstName &&
                            lastNameToSend == widget.lastName) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('لم يتم تعديل البيانات'),
                            ),
                          );
                          return;
                        }

                        context.read<ProfileCubit>().updateName(
                          firstName: firstNameToSend,
                          lastName: lastNameToSend,
                        );
                      }
                    },
            ),
          ),
        );
      },
    ),
  );
}
