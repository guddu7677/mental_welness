import 'package:flutter/material.dart';
import 'package:mental_welness/core/constant/app_textstyle.dart';

class CommonHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  final bool showNotification;
  final VoidCallback? onBack;

  const CommonHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = false,
    this.showNotification = true,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (showBack)
              GestureDetector(
                onTap: onBack ?? () => Navigator.pop(context),
                child: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.arrow_back_ios_new, size: 18),
                ),
              ),

            if (showBack) const SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextstyle.black16bold),
                if (subtitle != null)
                  Text(subtitle!,
                      style: AppTextstyle.black14bold),
              ],
            ),
          ],
        ),
        if (showNotification)
          Stack(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.notifications_active_outlined,color: Colors.black,),
              ),
              Positioned(
                right: 6,
                top: 2,
                child: Container(
                  height: 6,
                  width: 6,
                  decoration: const BoxDecoration(
                    color: Colors.pink,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}