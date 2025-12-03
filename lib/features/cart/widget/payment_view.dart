import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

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

              inputConfiguration: const InputConfiguration(
                cardNumberDecoration: InputDecoration(labelText: 'رقم البطاقة'),
                expiryDateDecoration: InputDecoration(
                  labelText: 'تاريخ الانتهاء',
                  hintText: 'MM/YY',
                ),
                cardHolderDecoration: InputDecoration(
                  labelText: 'اسم صاحب البطاقة',
                ),
              ),

              /// تحديث بيانات الكارت لحظيًا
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

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("تم الدفع بنجاح")),
                  );
                }
              },
              child: const Text("ادفع الآن"),
            ),
          ],
        ),
      ),
    ),
  );
}
