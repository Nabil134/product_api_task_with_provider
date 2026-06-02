import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CartActionButton extends StatelessWidget {
  const CartActionButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.greyColor,
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: AppColors.greyColor,
        ),
      ),
    );
  }
}