import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';

class SortWidget extends StatelessWidget {
  const SortWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: () {
          showCustomModalBottomSheet(
            context: context,
            builder: (context) {
              int selectedOption = 0;
              final List<String> options = [
                'الأكثر شيوعا',
                'أ>ي',
                'ي<أ',
                'منخفض إلي مرتفع',
                'مرتفع إلي منخفض',
                'الأحدث',
                'تخفيضات مميزة',
              ];

              return StatefulBuilder(
                builder: (context, setState) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                      ),
                      child: Text('ترتيب ب', style: theme.textTheme.titleLarge),
                    ),
                    ...List.generate(
                      options.length,
                      (index) => RadioListTile<int>(
                        value: index,
                        groupValue: selectedOption,
                        title: Text(options[index]),
                        onChanged: (value) =>
                            setState(() => selectedOption = value!),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 16.toW,
                        vertical: 16.toH,
                      ),
                      child: CustomButton(
                        text: const Text('تطبيق'),
                        onPressed: () => Navigator.pop(context, selectedOption),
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
              Text('ترتيب ب', style: theme.textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
