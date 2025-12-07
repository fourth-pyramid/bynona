import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';

import '../../repo/otp_repo.dart';
import '../../service/otp_service.dart';
import '../../view_model/otp_cubit/otp_cubit.dart';
import '../../view_model/otp_cubit/otp_state.dart';
import 'reset_password_view.dart';

class OtpView extends StatelessWidget {
  const OtpView({
    required this.email,
    this.flowType = OtpFlowType.signup,
    super.key,
  });
  final String email;
  final OtpFlowType flowType;

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => OtpCubit(
        otpRepo: OtpRepo(otpService: OtpService()),
        flowType: flowType,
      )..startTimer(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.toW, vertical: 24.toH),
          child: BlocConsumer<OtpCubit, OtpState>(
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: (context, state) {
              if (state.status == OtpStatus.success) {
                if (state.flowType == OtpFlowType.forgotPassword) {
                  navigateWithTransition(
                    type: TransitionType.fade,
                    context,
                    ResetPasswordView(
                      email: email,
                      resetToken: state.resetToken ?? '',
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              } else if (state.status == OtpStatus.error) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              final cubit = context.read<OtpCubit>();
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    localizations.otp_verification,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.toH),
                  Text(
                    localizations.enter_otp,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 40.toH),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: OTPTextField(
                      length: 6,
                      width: MediaQuery.of(context).size.width,
                      fieldWidth: 50.toW,
                      style: theme.textTheme.titleMedium!,
                      textFieldAlignment: MainAxisAlignment.spaceAround,
                      fieldStyle: FieldStyle.box,
                      otpFieldStyle: OtpFieldStyle(
                        borderColor: theme.colorScheme.primary,
                        focusBorderColor: theme.colorScheme.primary,
                      ),

                      onChanged: cubit.setOtpCode,
                      onCompleted: cubit.setOtpCode,
                    ),
                  ),
                  SizedBox(height: 40.toH),

                  CustomButton(
                    text: state.status == OtpStatus.loading
                        ? const CustomLoadingIndicator()
                        : Text(localizations.verify),
                    onPressed: () => cubit.verifyOtp(email),
                  ),
                  SizedBox(height: 20.toH),
                  TextButton(
                    onPressed: state.remainingSeconds == 0
                        ? () => cubit.resendOtp(email)
                        : null,
                    child: Text(
                      state.remainingSeconds == 0
                          ? localizations.resend_code
                          : '${localizations.resend_after} ${formatTime(state.remainingSeconds)}',
                      style: TextStyle(
                        color: state.remainingSeconds == 0
                            ? theme.colorScheme.primary
                            : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
