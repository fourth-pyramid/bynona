import 'dart:async';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../../../core/service/dio_helper.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../l10n/app_localizations.dart';

class OtpView extends StatefulWidget {
  const OtpView({required this.email, super.key});
  final String email;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  Timer? timer;
  int remainingSeconds = 0; // = 600 لاحقًا (10 دقائق)
  bool isLoading = false;
  final OtpFieldController otpController = OtpFieldController();
  String otpCode = '';

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    setState(() {
      remainingSeconds = 600; // 10 دقائق
    });

    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingSeconds == 0) {
        t.cancel();
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              localizations.otp_verification,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              localizations.enter_otp,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 40),
            Directionality(
              textDirection: TextDirection.ltr,
              child: OTPTextField(
                controller: otpController,
                otpFieldStyle: OtpFieldStyle(
                  enabledBorderColor: AppColors.primary,
                ),
                length: 6,
                width: MediaQuery.of(context).size.width,
                fieldWidth: 50,
                style: theme.textTheme.titleMedium!,
                textFieldAlignment: MainAxisAlignment.spaceAround,
                fieldStyle: FieldStyle.box,
                onChanged: (pin) {
                  otpCode = pin;
                },
                onCompleted: (pin) {
                  otpCode = pin;
                  debugPrint('Completed: $pin');
                },
              ),
            ),
            const SizedBox(height: 40),

            isLoading
                ? const Center(child: CircularProgressIndicator())
                : CustomButton(
                    text: localizations.verify,
                    onPressed: () async {
                      try {
                        setState(() {
                          isLoading = true;
                        });
                        await DioHelper.postData(
                          url: 'verify-otp',
                          data: {'otp': otpCode, 'email': widget.email},
                        );
                        setState(() {
                          isLoading = false;
                        });
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                        });
                        if (e is CustomDioError && context.mounted) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(e.message)));
                        }
                      }
                    },
                  ),

            const SizedBox(height: 20),

            // 🔥 لو لسه العداد شغال نمنع الضغط
            TextButton(
              onPressed: remainingSeconds == 0
                  ? () async {
                      try {
                        await DioHelper.postData(
                          url: 'resend-otp',
                          data: {'email': widget.email},
                        );

                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(localizations.code_sent_successfully),
                          ),
                        );

                        startTimer(); // 🔥 تشغيل العداد
                      } catch (e) {
                        if (e is CustomDioError && context.mounted) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(e.message)));
                        }
                      }
                    }
                  : null, // Disabled
              child: Text(
                remainingSeconds == 0
                    ? localizations.resend_code
                    : '${localizations.resend_after} ${formatTime(remainingSeconds)}',
                style: TextStyle(
                  color: remainingSeconds == 0
                      ? AppColors.primary
                      : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
