import 'package:flutter/material.dart';
import 'package:food_delevry_app/theme/style.dart';

class ButtonContainerWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final String title;
  final VoidCallback? onTap;
  final bool? hasIcon;
  final IconData? icon;
  const ButtonContainerWidget({
    Key? key,
    this.width = double.infinity,
    this.height = 40,
    required this.title,
    this.onTap,
    this.hasIcon = false,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: hasIcon == true
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white)),
                    const SizedBox(width: 5),
                    Icon(icon, color: AppColors.whiteColor, size: 15),
                  ],
                )
              : Text(title, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
