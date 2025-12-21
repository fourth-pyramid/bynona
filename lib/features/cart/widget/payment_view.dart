import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../l10n/app_localizations.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.checkout_text)),
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// كارت الفيزا
                    CreditCardWidget(
                      labelCardHolder: localizations.card_holder_name_text,
                      cardNumber: cardNumber,
                      expiryDate: expiryDate,
                      cardHolderName: cardHolderName,
                      cvvCode: cvvCode,
                      showBackView: isCvvFocused,
                      obscureCardNumber: false,
                      obscureCardCvv: false,
                      isHolderNameVisible: true,
                      onCreditCardWidgetChange: (brand) {},
                    ),

                    /// نموذج البيانات
                    CreditCardForm(
                      formKey: formKey,
                      obscureCvv: true,
                      cardNumber: cardNumber,
                      expiryDate: expiryDate,
                      cardHolderName: cardHolderName,
                      cvvCode: cvvCode,

                      cvvValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.enter_cvv_text;
                        } else if (value.length != 3) {
                          return localizations.three_digits_only_text;
                        }
                        return null;
                      },

                      inputConfiguration: InputConfiguration(
                        cardNumberDecoration: InputDecoration(
                          labelText: localizations.card_number_text,
                        ),
                        expiryDateDecoration: InputDecoration(
                          labelText: localizations.expiry_date_text,
                          hintText: 'MM/YY',
                        ),
                        cardHolderDecoration: InputDecoration(
                          labelText: localizations.card_holder_name_text,
                        ),
                        cvvCodeDecoration: const InputDecoration(
                          labelText: 'CVV',
                        ),
                      ),

                      onCreditCardModelChange: (CreditCardModel data) {
                        setState(() {
                          cardNumber = data.cardNumber;
                          expiryDate = data.expiryDate;
                          cardHolderName = data.cardHolderName;
                          cvvCode = data.cvvCode;
                          isCvvFocused = data.isCvvFocused;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.0.toW,
                vertical: 20.toH,
              ),
              child: CustomButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          localizations.payment_success_message_text,
                        ),
                      ),
                    );
                  }
                },
                text: Text(localizations.pay_now_button_text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
