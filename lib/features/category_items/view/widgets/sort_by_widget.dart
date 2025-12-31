import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/product_models.dart';
import '../../view_model/category_items_cubit.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../../l10n/app_localizations.dart';

class SortWidget extends StatelessWidget {
  const SortWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: () {
          final cubit = context.read<CategoryItemsCubit>();
          showCustomModalBottomSheet(
            context: context,
            builder: (context) {
              final activeSort = cubit.state.activeSort;
              final ValueNotifier<int> selectedOptionNotifier =
                  ValueNotifier<int>(activeSort?.index ?? 0);
              final List<String> options = [
                localizations.most_popular_text,
                localizations.a_to_z_text,
                localizations.z_to_a_text,
                localizations.low_to_high_text,
                localizations.high_to_low_text,
                localizations.latest_text,
                localizations.featured_discounts_text,
              ];

              return ValueListenableBuilder<int>(
                valueListenable: selectedOptionNotifier,
                builder: (context, selectedOption, _) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                      ),
                      child: Text(
                        localizations.sort_by_text,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    RadioGroup<int>(
                      groupValue: selectedOption,
                      onChanged: (value) =>
                          selectedOptionNotifier.value = value!,
                      child: Column(
                        children: List.generate(
                          options.length,
                          (index) => RadioListTile<int>(
                            value: index,
                            title: Text(options[index]),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 16.toW,
                        vertical: 16.toH,
                      ),
                      child: CustomButton(
                        text: Text(localizations.apply_text),
                        onPressed: () {
                          final sort = ProductSort.values[selectedOption];
                          cubit.applySort(sort);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(vertical: 10.toH),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/sort_vertical.png',
                width: 20.toW,
                height: 20.toH,
                color: theme.textTheme.titleMedium?.color,
              ),
              SizedBox(width: 6.toW),
              Text(
                localizations.sort_by_text,
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
