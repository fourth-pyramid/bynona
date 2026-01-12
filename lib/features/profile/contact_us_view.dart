import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/service/service_locator.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/responsive_helper.dart';
import 'cubit/contact_cubit.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => getIt<ContactCubit>()..getContactInfo(),
    child: const _ContactUsContent(),
  );
}

class _ContactUsContent extends StatelessWidget {
  const _ContactUsContent();

  Future<void> _launchUrl(String? urlString, {String scheme = ''}) async {
    if (urlString == null || urlString.isEmpty) return;

    final Uri uri = scheme.isNotEmpty
        ? Uri(scheme: scheme, path: urlString)
        : Uri.parse(urlString);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.contact_us_text),
        centerTitle: true,
      ),
      body: InternetStateManager(
        onRestoreInternetConnection: () =>
            context.read<ContactCubit>().getContactInfo(),
        noInternetScreen: const NoInternetScreen(),
        child: BlocBuilder<ContactCubit, ContactState>(
          builder: (context, state) {
            if (state is ContactError) {
              return Center(child: Text(state.message));
            }

            final contact = state is ContactLoaded ? state.contact : null;
            final isLoading =
                state is ContactLoading || state is ContactInitial;

            return Skeletonizer(
              enabled: isLoading,
              child: SingleChildScrollView(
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
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 40.toH),
                    if (contact?.phone != null || isLoading)
                      _buildContactCard(
                        theme,
                        icon: Icons.phone_android_rounded,
                        title: localizations.phone_text,
                        subtitle: contact?.phone ?? 'Loading...',
                        onTap: () =>
                            _launchUrl('+20${contact?.phone}', scheme: 'tel'),
                      ),
                    SizedBox(height: 16.toH),
                    if (contact?.email != null || isLoading)
                      _buildContactCard(
                        theme,
                        icon: Icons.email_rounded,
                        title: localizations.email_text,
                        subtitle: contact?.email ?? 'Loading...',
                        onTap: () =>
                            _launchUrl(contact?.email, scheme: 'mailto'),
                      ),
                    SizedBox(height: 16.toH),
                    if (contact?.address != null || isLoading)
                      _buildContactCard(
                        theme,
                        icon: Icons.location_on_rounded,
                        title: localizations.address_text,
                        subtitle: contact?.address ?? 'Loading...',
                        onTap:
                            () {}, // Address usually doesn't need action or map
                      ),
                    SizedBox(height: 40.toH),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (contact?.facebook != null || isLoading)
                          _buildSocialIcon(
                            theme: theme,
                            icon: Icons.facebook,
                            color: Colors.blue[800]!,
                            onTap: () => _launchUrl(contact?.facebook),
                          ),
                        if (contact?.whatsapp != null || isLoading) ...[
                          SizedBox(width: 30.toW),
                          _buildSocialIcon(
                            theme: theme,
                            imagePath: 'assets/icons/whatsapp_icon.png',
                            color: Colors.green,
                            onTap: () => _launchUrl(
                              'https://wa.me/+20${contact?.whatsapp}',
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 40.toH),
                  ],
                ),
              ),
            );
          },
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

  Widget _buildSocialIcon({
    required ThemeData theme,
    required Color color,
    required VoidCallback onTap,
    IconData? icon,
    String? imagePath,
  }) => Material(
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
        child: icon != null
            ? Icon(icon, color: color, size: 32.toR)
            : Image.asset(imagePath!, width: 32.toR, height: 32.toR),
      ),
    ),
  );
}
