import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';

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
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الدفع')),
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
                    labelCardHolder: 'اسم صاحب البطاقة',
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
                        return 'برجاء إدخال CVV';
                      } else if (value.length != 3) {
                        return 'يجب أن يكون 3 أرقام فقط';
                      }
                      return null;
                    },

                    inputConfiguration: const InputConfiguration(
                      cardNumberDecoration: InputDecoration(
                        labelText: 'رقم البطاقة',
                      ),
                      expiryDateDecoration: InputDecoration(
                        labelText: 'تاريخ الانتهاء',
                        hintText: 'MM/YY',
                      ),
                      cardHolderDecoration: InputDecoration(
                        labelText: 'اسم صاحب البطاقة',
                      ),
                      cvvCodeDecoration: InputDecoration(labelText: 'CVV'),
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
                    const SnackBar(content: Text("تم الدفع بنجاح")),
                  );
                }
              },
              text: const Text("ادفع الآن"),
            ),
          ),
        ],
      ),
    ),
  );
}
