import 'dart:async';

import 'package:bynona/core/service/cache_helper.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/custom_snack_bar.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/features/setting_profile/service/profile_service.dart';
import 'package:bynona/features/setting_profile/view_model/profile_cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phone_text_field/phone_text_field.dart';

class ChangePhoneNumber extends StatelessWidget {
  const ChangePhoneNumber({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) {
      final cubit = ProfileCubit(ProfileService());
      unawaited(cubit.getProfile());
      return cubit;
    },
    child: const _ChangePhoneNumberBody(),
  );
}

class _ChangePhoneNumberBody extends StatefulWidget {
  const _ChangePhoneNumberBody();

  @override
  State<_ChangePhoneNumberBody> createState() => _ChangePhoneNumberBodyState();
}

class _ChangePhoneNumberBodyState extends State<_ChangePhoneNumberBody> {
  final ValueNotifier<String> _phoneNumberNotifier = ValueNotifier<String>('');
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneNumberNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdated) {
            CustomSnackBar.show(
              context,
              context.l10n.phone_number_changed_success_text,
            );
            Navigator.pop(context);
          } else if (state is ProfileError) {
            CustomSnackBar.show(context, state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is ProfileUpdating;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.edit_phone_text)),
            body: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhoneTextField(
                          invalidNumberMessage:
                              context.l10n.phone_number_validation_error,
                          dialogTitle: '',
                          initialCountryCode: 'EG',
                          searchTextStyle: context.theme.textTheme.titleMedium,
                          decoration: InputDecoration(
                            labelText: context.l10n.phone_number_text,
                            labelStyle: context.theme.textTheme.titleMedium,
                            border: context.theme.inputDecorationTheme.border,
                          ),
                          searchFieldInputDecoration: InputDecoration(
                            hintText: context.l10n.search_country_text,
                            border: context.theme.inputDecorationTheme.border,
                            suffixIcon: const Icon(Icons.search),
                          ),
                          onChanged: (phoneNumber) {
                            _phoneNumberNotifier.value =
                                phoneNumber.completeNumber;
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
                  text: Text(context.l10n.save_text),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final cubit = context.read<ProfileCubit>();
                      final currentUser = CacheHelper.getUser();

                      if (currentUser != null) {
                        unawaited(cubit.updatePhone(phone: _phoneNumberNotifier.value));
                      } else {
                        CustomSnackBar.show(
                          context,
                          context.l10n.error_occurred_text,
                        );
                      }
                    }
                  },
                ),
              ),
            ),
          );
        },
      );
}
