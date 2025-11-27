import 'package:flutter/material.dart';

import '../../core/utils/navigation_helper.dart';


import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_form_field.dart';
import 'widget/change_acount.dart';
import 'widget/setting_item.dart';

class SettingProfileView extends StatelessWidget {
  const SettingProfileView({super.key});

  @override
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
            const Text(
              'تعديل الملف الشخصي',
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // المحتوى اللي ممكن يعمل scroll
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFormField(hint: 'الاسم الاول', theme: theme),
                    const SizedBox(height: 16),
                    CustomFormField(hint: 'الاسم الاخير', theme: theme),
                    const SizedBox(height: 16),
                    const Text(
                      'إعدادات',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SettingItem(
                      title: 'تغيير البريد الإلكتروني',
                      subtitle: 'تغيير البريد الإلكتروني في المعلومات الشخصية',
                      icon: Icons.mail_outline,
                      onTap: () {
                        navigateWithTransition(
                          context,
                          const ChangeAcount(),
                          type: TransitionType.fade,
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SettingItem(
                      title: ' تغيير الهاتف ',
                      subtitle: ' تغيير الهاتف الشخصي الخاص بك  ',
                      image: Image.asset(
                        'assets/icons/call2.png',
                        width: 24,
                        height: 24,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SettingItem(
                      title: '  تغيير كلمة المرور',
                      subtitle: ' تغيير كلمة السر',
                      icon: Icons.lock,
                    ),
                    const SizedBox(height: 20), // مساحة افتراضية أسفل المحتوى
                  ],
                ),
              ),
            ),

            // الزرار ثابت في أسفل الشاشة
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
              child: CustomButton(text: 'حفظ ', onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
