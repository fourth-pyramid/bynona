import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../../core/service/cache_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../service/profile_service.dart';
import '../view_model/profile_cubit/profile_cubit.dart';
import '../../../l10n/app_localizations.dart';

class ChangePhoneNumber extends StatelessWidget {
  const ChangePhoneNumber({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ProfileCubit(ProfileService())..getProfile(),
    child: const _ChangePhoneNumberBody(),
  );
}

class _ChangePhoneNumberBody extends StatefulWidget {
  const _ChangePhoneNumberBody();

  @override
  State<_ChangePhoneNumberBody> createState() => _ChangePhoneNumberBodyState();
}

class _ChangePhoneNumberBodyState extends State<_ChangePhoneNumberBody> {
  String _phoneNumber = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم تغيير رقم الهاتف بنجاح')),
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
        return Scaffold(
          appBar: AppBar(title: Text(localizations.edit_phone_text)),
          body: SafeArea(
            child: Form(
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
                              localizations.phone_number_validation_error,
                          dialogTitle: '',
                          initialCountryCode: 'EG',
                          searchTextStyle: theme.textTheme.titleMedium,
                          decoration: InputDecoration(
                            labelText: localizations.phone_number_text,
                            labelStyle: theme.textTheme.titleMedium,
                            border: theme.inputDecorationTheme.border,
                          ),
                          searchFieldInputDecoration: InputDecoration(
                            hintText: localizations.search_country_text,
                            border: theme.inputDecorationTheme.border,
                            suffixIcon: const Icon(Icons.search),
                          ),
                          onChanged: (phoneNumber) {
                            setState(() {
                              _phoneNumber = phoneNumber.completeNumber;
                            });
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
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.toW),
            child: CustomButton(
              text: isLoading
                  ? const CustomLoadingIndicator()
                  : Text(localizations.save_text),
              onPressed: isLoading
                  ? null
                  : () {
                      if (_formKey.currentState!.validate()) {
                        final cubit = context.read<ProfileCubit>();
                        final currentUser = CacheHelper.getUser();

                        if (currentUser != null) {
                          cubit.updatePhone(phone: _phoneNumber);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Failed to load user data'),
                            ),
                          );
                        }
                      }
                    },
            ),
          ),
        );
      },
    );
  }
}
