import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
<<<<<<< HEAD
    required this.title,
    required this.subtitle,
    this.image,

=======
    required this.title,  this.subtitle, this.image,
    
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584
    super.key,
    this.onTap,
    this.icon,
  });
  final String title;
  final String? subtitle;
  final Image? image;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    child: Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xffD9D9D9),
            child: icon != null
                ? Icon(icon, color: Colors.grey.shade500)
                : image,
          ),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 20),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                textAlign: TextAlign.right,
                style: AppTextStyles().titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.right,
                style: AppTextStyles().bodySmall.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          onTap: onTap,
        ),
<<<<<<< HEAD
      ],
    ),
=======
        trailing: const Icon(Icons.arrow_forward_ios_rounded , size: 20,),
        title: Text(
          title,
          textAlign: TextAlign.right,
          style:  AppTextStyles().titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      ),
        ),
        subtitle: Text(
          subtitle!,
          textAlign: TextAlign.right,
          style: AppTextStyles().bodySmall.copyWith(
                        color: Colors.grey.shade600
        )),
        onTap: onTap,
      ),
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584
  );
}
