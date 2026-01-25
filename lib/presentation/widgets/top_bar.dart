import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../data/models/user_model.dart';
import '../controllers/main_controller.dart';


class TopBar extends StatelessWidget implements PreferredSizeWidget {
  // 其他參數同前一版...

  final IconData leftIcon;
  final VoidCallback? onLeftTap;
  final IconData rightIcon;
  final VoidCallback? onRightTap;
  final String? title;
  final Color backgroundColor;

  const TopBar({
    super.key,
    required this.leftIcon,
    this.onLeftTap,
    required this.rightIcon,
    this.onRightTap,
    this.title,
    this.backgroundColor = Colors.white,
  });

  @override
  Size get preferredSize => const Size.fromHeight(50); // 50dp 高度

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 50, // 內部也用 50，確保一致
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(leftIcon),
                onPressed: onLeftTap,
              ),
              if (title != null)
                Expanded(
                  child: Center(
                    child: Text(
                      title!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
              else
                const Spacer(),
              IconButton(
                icon: Icon(rightIcon),
                onPressed: onRightTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
