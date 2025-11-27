import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/utils/custom_button.dart';
import '../../../core/utils/custom_form_field.dart';




class ChangeAcount extends StatelessWidget {
  const ChangeAcount({super.key});

  @override
  // ignore: prefer_expression_function_bodies
  Widget build(BuildContext context) {
     final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false, // مهم: الزرار مش يتحرك مع الكيبورد
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_outlined,
                size: 18,
                color: Colors.black,
              ),
            ),
            Text(
              '  تغيير البريد الإلكتروني ف المعلومات الشخصية',
              style: AppTextStyles().titleSmall.copyWith(
                color: Colors.black,
                
              ),
              
            ),
          ],
        ),
      ),
   
      body:SafeArea(
        child: Column(
          children: [
            // المحتوى اللي ممكن يعمل scroll
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFormField(hint: ' البريد الإلكتروني', theme: theme),
                    const SizedBox(height: 16),
                    
                  ]
                ),
              ),
            ),

            // الزرار ثابت في أسفل الشاشة
            Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 16, bottom: 24),
              child: CustomButton(text: 'حفظ ', onPressed: () {}),
            ),
          ],
        ),
      ),
         
                  
    );
  }
}