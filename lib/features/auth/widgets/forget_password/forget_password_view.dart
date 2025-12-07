import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../repo/otp_repo.dart';
import '../../service/otp_service.dart';
import '../../view_model/forgot_password_cubit/forgot_password_cubit.dart';
import '../../view_model/forgot_password_cubit/forgot_password_state.dart';
import '../../view_model/otp_cubit/otp_state.dart';
import 'otp_view.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({required this.localizations, super.key});
  final AppLocalizations localizations;

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = widget.localizations;

    return BlocProvider(
      create: (_) =>
          ForgotPasswordCubit(otpRepo: OtpRepo(otpService: OtpService())),
      child: Scaffold(
        appBar: AppBar(title: Text(localizations.reset_password_text)),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.toW, vertical: 20.toH),
            child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                if (state.status == ForgotPasswordStatus.success) {
                  navigateWithTransition(
                    type: TransitionType.fade,
                    context,
                    OtpView(
                      email: _emailController.text,
                      flowType: OtpFlowType.forgotPassword,
                    ),
                  );
                } else if (state.status == ForgotPasswordStatus.failure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                final cubit = context.read<ForgotPasswordCubit>();

                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: _emailController,
                        hint: localizations.email_text,
                        theme: theme,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return localizations.email_validation_error;
                          }

                          if (!RegExp(
                            r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
                          ).hasMatch(value)) {
                            return localizations.email_validation_error;
                          }

                          return null;
                        },
                      ),
                      const Spacer(),

                      CustomButton(
                        text: state.status == ForgotPasswordStatus.loading
                            ? const CustomLoadingIndicator()
                            : Text(localizations.send_button),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            cubit.sendEmail(_emailController.text);
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
