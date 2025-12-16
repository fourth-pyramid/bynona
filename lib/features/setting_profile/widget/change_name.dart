import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/responsive_helper.dart';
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
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => ProfileCubit(ProfileService()),
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(localizations.name_updated_successfully_text),
              ),
            );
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
            appBar: AppBar(title: Text(localizations.change_name_text)),
            body: SingleChildScrollView(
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
                              return '${localizations.first_name_text} ${localizations.required_text}';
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
                              return '${localizations.last_name_text} ${localizations.required_text}';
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
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16.toW,
                  right: 16.toW,
                  bottom: 8.toH,
                ),
                child: CustomButton(
                  isLoading: isLoading,
                  text: Text(localizations.save_text),
                  onPressed: () {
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
                          SnackBar(
                            content: Text(localizations.data_not_updated_text),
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
            ),
          );
        },
      ),
    );
  }
}
