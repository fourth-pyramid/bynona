import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/service/auth_service.dart';
import '../../../../core/service/service_locator.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/custom_snack_bar.dart';
import '../../../../core/utils/show_login_dialog.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../view_model/reviews_cubit/review_cubit.dart';
import '../../view_model/reviews_cubit/review_state.dart';

class AddReviewSection extends StatefulWidget {
  const AddReviewSection({required this.productId, super.key});

  final int productId;

  @override
  State<AddReviewSection> createState() => _AddReviewSectionState();
}

class _AddReviewSectionState extends State<AddReviewSection> {
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  final ValueNotifier<double> _rateNotifier = ValueNotifier<double>(0);

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    _rateNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.all(16.toW),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.add_your_review_text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.toH),

          /// stars input
          ValueListenableBuilder<double>(
            valueListenable: _rateNotifier,
            builder: (context, rate, _) => _StarsInput(
              initialRate: rate,
              onRateChanged: (newRate) {
                _rateNotifier.value = newRate;
              },
            ),
          ),
          SizedBox(height: 8.toH),

          /// comment field and submit button
          Row(
            children: [
              Expanded(
                child: CustomFormField(
                  controller: _commentController,
                  focusNode: _commentFocusNode,
                  theme: theme,
                  hint: localizations.write_comment_hint_text,
                ),
              ),
              SizedBox(width: 8.toW),

              /// submit button
              BlocBuilder<ReviewCubit, ReviewState>(
                builder: (context, state) {
                  final bool isLoading = state.status == ReviewStatus.loading;
                  return CustomButton(
                    width: 60, // Set a smaller width for the icon/text button
                    onPressed: isLoading
                        ? null
                        : () {
                            if (getIt<AuthService>().isLoggedIn) {
                              if (_rateNotifier.value == 0) {
                                CustomSnackBar.show(
                                  context,
                                  localizations.please_select_rating_text,
                                );
                                return;
                              }
                              context.read<ReviewCubit>().addReview(
                                productId: widget.productId,
                                rate: _rateNotifier.value,
                                comment: _commentController.text.trim(),
                              );
                              _commentController.clear();
                              _commentFocusNode.unfocus();
                              _rateNotifier.value = 0;
                            } else {
                              showLoginDialog(context);
                            }
                          },
                    text: isLoading
                        ? const Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        : const Icon(Icons.send, color: Colors.white),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Stars input widget
class _StarsInput extends StatelessWidget {
  const _StarsInput({required this.initialRate, required this.onRateChanged});

  final double initialRate;
  final void Function(double) onRateChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(5, (index) {
      final filled = index < initialRate;
      return IconButton(
        onPressed: () => onRateChanged(index + 1.0),
        icon: Icon(
          filled ? Icons.star : Icons.star_border,
          color: Colors.amber,
        ),
      );
    }),
  );
}
