import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/responsive_helper.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.contact_us_text),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.toW),
        child: Column(
          children: [
            SizedBox(height: 20.toH),
            CircleAvatar(
              radius: 50.toR,
              backgroundColor: theme.primaryColor.withAlpha(
                (0.1 * 255).toInt(),
              ),
              child: Icon(
                Icons.support_agent_rounded,
                size: 60.toR,
                color: theme.primaryColor,
              ),
            ),
            SizedBox(height: 24.toH),
            Text(
              localizations.contact_us_text,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.toH),
            Text(
              'نحن هنا لمساعدتكم دائماً',
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            SizedBox(height: 40.toH),
            _buildContactCard(
              theme,
              icon: Icons.phone_android_rounded,
              title: localizations.phone_text,
              subtitle: '+20 123 456 7890',
              onTap: () {},
            ),
            SizedBox(height: 16.toH),
            _buildContactCard(
              theme,
              icon: Icons.email_rounded,
              title: localizations.email_text,
              subtitle: 'support@baynona.com',
              onTap: () {},
            ),
            SizedBox(height: 16.toH),
            _buildContactCard(
              theme,
              icon: Icons.location_on_rounded,
              title: localizations.address_text,
              subtitle: 'القاهرة، مصر',
              onTap: () {},
            ),
            SizedBox(height: 40.toH),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(
                  theme,
                  Icons.facebook,
                  Colors.blue[800]!,
                  () {},
                ),
                SizedBox(width: 30.toW),
                _buildSocialIcon(theme, Icons.phone, Colors.green, () {}),
              ],
            ),
            SizedBox(height: 40.toH),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) => Container(
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(16.toR),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha((0.05 * 255).toInt()),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(16.toR),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: 20.toW,
          vertical: 8.toH,
        ),
        leading: Container(
          padding: EdgeInsets.all(10.toR),
          decoration: BoxDecoration(
            color: theme.primaryColor.withAlpha((0.1 * 255).toInt()),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: theme.primaryColor),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle, style: theme.textTheme.bodyMedium),
        onTap: onTap,
      ),
    ),
  );

  Widget _buildSocialIcon(
    ThemeData theme,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Ink(
        padding: EdgeInsets.all(16.toR),
        decoration: BoxDecoration(
          color: color.withAlpha((0.1 * 255).toInt()),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 32.toR),
      ),
    ),
  );
}
