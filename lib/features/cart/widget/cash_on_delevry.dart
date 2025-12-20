import 'package:flutter/material.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../core/utils/widgets/divider.dart';
import '../../../l10n/app_localizations.dart';

class CashOnDelevry extends StatelessWidget {
  const CashOnDelevry({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.cash_on_delivery_text)),
      body: SafeArea(
        child: Column(
          children: [
            SingleChildScrollView(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 10.toW,
                vertical: 18.toH,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFormField(
                    hint: localizations.enter_full_name_text,
                    theme: theme,
                  ),

                  SizedBox(height: 12.toH),
                  PhoneTextField(
                    invalidNumberMessage:
                        localizations.phone_number_validation_error,
                    dialogTitle: '',
                    initialCountryCode: 'EG',
                    searchTextStyle: theme.textTheme.titleMedium,
                    decoration: InputDecoration(
                      labelText: localizations.phone_number_text,

                      border: theme.inputDecorationTheme.border,
                    ),
                    searchFieldInputDecoration: InputDecoration(
                      hintText: localizations.search_country_text,
                      border: theme.inputDecorationTheme.border,
                      suffixIcon: const Icon(Icons.search),
                    ),
                    onChanged: (phoneNumber) {
                      debugPrint(phoneNumber.completeNumber);
                    },
                  ),

                  SizedBox(height: 12.toH),
                  CustomFormField(
                    hint: localizations.enter_address_text,
                    theme: theme,
                  ),
                  SizedBox(height: 16.toH),
                  Text(
                    localizations.prices_text,
                    style: theme.textTheme.titleMedium,
                  ),
                  SizedBox(height: 12.toH),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        localizations.price_before_shipping_text,
                        style: theme.textTheme.bodyMedium,
                      ),
                      Text(
                        '${localizations.egp_text} 500',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),

                  SizedBox(height: 6.toH),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        localizations.shipping_fee_text,
                        style: theme.textTheme.bodyMedium,
                      ),
                      Text(
                        '${localizations.egp_text} 50',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),

                  const CustomDivier(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        localizations.total_price_text,
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        '${localizations.egp_text} 550',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsDirectional.only(
          start: 16.toW,
          end: 16.toW,
          bottom: 8.toH,
        ),
        child: CustomButton(
          text: Text(localizations.save_text),
          onPressed: () {},
        ),
      ),
    );
  }
}
