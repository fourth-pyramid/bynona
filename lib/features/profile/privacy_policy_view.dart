import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/responsive_helper.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.privacy_policy_text),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.toW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(theme, localizations.privacy_text),
            _buildSectionContent(
              theme,
              'تعتبر خصوصيتك أمراً بالغ الأهمية بالنسبة لنا في "بينونة". توضح سياسة الخصوصية هذه أنواع المعلومات الشخصية التي نجمعها وكيفية استخدامنا لها وحمايتها.',
            ),
            _buildSectionTitle(theme, '1. المعلومات التي نجمعها'),
            _buildSectionContent(
              theme,
              'عند استخدامك لتطبيقنا، قد نقوم بجمع المعلومات التالية:\n'
              '• المعلومات الشخصية: الاسم، عنوان البريد الإلكتروني، رقم الهاتف، وعنوان الشحن.\n'
              '• معلومات الطلبات: تفاصيل المنتجات التي تشتريها وتاريخ معاملاتك.\n'
              '• معلومات الجهاز: نوع الجهاز، نظام التشغيل، ومعرفات الجهاز الفريدة.',
            ),
            _buildSectionTitle(theme, '2. كيف نستخدم معلوماتك'),
            _buildSectionContent(
              theme,
              'نستخدم المعلومات التي نجمعها للأغراض التالية:\n'
              '• معالجة وتسليم طلباتك.\n'
              '• تحسين خدماتنا وتجربة المستخدم في التطبيق.\n'
              '• التواصل معك بخصوص طلباتك أو تزويدك بالعروض والتحديثات.\n'
              '• أغراض الأمان ومنع الاحتيال.',
            ),
            _buildSectionTitle(theme, '3. مشاركة المعلومات'),
            _buildSectionContent(
              theme,
              'نحن لا نبيع معلوماتك الشخصية لأطراف ثالثة. قد نشارك معلوماتك فقط مع شركات الشحن والتوصيل لضمان وصول طلباتك، ومزودي خدمات الدفع، أو إذا كان ذلك مطلوباً بموجب القانون.',
            ),
            _buildSectionTitle(theme, '4. حماية البيانات'),
            _buildSectionContent(
              theme,
              'نحن نتخذ إجراءات أمنية تقنية وإدارية مناسبة لحماية معلوماتك من الوصول غير المصرح به أو التغيير أو الإفصاح أو الإتلاف.',
            ),
            _buildSectionTitle(theme, '5. حقوقك'),
            _buildSectionContent(
              theme,
              'لديك الحق في الوصول إلى معلوماتك الشخصية، وتصحيحها، أو طلب حذفها من خلال إعدادات الحساب أو التواصل معنا.',
            ),
            SizedBox(height: 20.toH),
            Center(
              child: Text(
                '© 2026 بينونة (Baynona)',
                style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
            ),
            SizedBox(height: 10.toH),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) => Padding(
    padding: EdgeInsets.only(top: 20.toH, bottom: 8.toH),
    child: Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.primaryColor,
      ),
    ),
  );

  Widget _buildSectionContent(ThemeData theme, String content) =>
      Text(content, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5));
}
