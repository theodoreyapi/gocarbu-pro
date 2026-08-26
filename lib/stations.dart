import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:sizer/sizer.dart';

Widget chip(String label, {Color? dotColor}) => Container(
  margin: const EdgeInsets.only(right: 8),
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
  decoration: BoxDecoration(
    color: Colors.white.withValues(alpha: .2),
    borderRadius: BorderRadius.circular(99),
    border: Border.all(color: Colors.white.withValues(alpha: .3)),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (dotColor != null) ...[
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
      ],
      Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    ],
  ),
);

Widget proCard({required Widget child, EdgeInsets? padding}) => Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border),
    boxShadow: [
      BoxShadow(color: Colors.black.withValues(alpha: .04), blurRadius: 8),
    ],
  ),
  child: padding != null ? Padding(padding: padding, child: child) : child,
);

Widget kpiCard(
  IconData icon,
  Color iconBg,
  Color iconColor,
  String value,
  String label, {
  String? change,
  bool up = true,
}) => Container(
  padding: EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(3.w),
    border: Border.all(color: AppColors.border),
  ),
  child: Column(
    crossAxisAlignment: .start,
    children: [
      Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: iconBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 16),
      ),
      SizedBox(height: 8),
      Text(
        value,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
      ),
      Text(label, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
      if (change != null) ...[
        SizedBox(height: 3),
        Row(
          children: [
            Icon(
              up ? Icons.arrow_upward : Icons.arrow_downward,
              size: 11,
              color: up ? AppColors.green : AppColors.red,
            ),
            SizedBox(width: 2),
            Text(
              change,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: up ? AppColors.green : AppColors.red,
              ),
            ),
          ],
        ),
      ],
    ],
  ),
);

Widget proToggle(String label, bool value, ValueChanged<bool> onChanged) =>
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.orange,
          ),
        ],
      ),
    );

Widget proTextField({
  String? hint,
  String? initialValue,
  TextInputType type = TextInputType.text,
  Color? borderColor,
  int maxLines = 1,
  TextEditingController? controller,
  bool obscureText = false,
  Widget? suffixIcon,
}) => TextFormField(
  controller: controller,
  obscureText: obscureText,
  keyboardType: type,
  maxLines: maxLines,
  initialValue: controller != null ? null : initialValue,
  decoration: InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: Color(0xFFAAAAAA)),
    filled: true,
    fillColor: AppColors.bg,
    suffixIcon: suffixIcon,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(3.w),
      borderSide: BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(3.w),
      borderSide: BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(3.w),
      borderSide: BorderSide(
        width: 1.5,
        color: borderColor ?? AppColors.orange,
      ),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  ),
);

Widget orangeBtn(String label, {VoidCallback? onTap, IconData? icon}) =>
    GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.orange,
          borderRadius: BorderRadius.circular(13),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );

void toast(BuildContext ctx, String msg, {bool success = true}) {
  ScaffoldMessenger.of(ctx).showSnackBar(
    SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: success ? AppColors.green : AppColors.orange,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      duration: const Duration(seconds: 2),
    ),
  );
}

Widget badge(String label, Color bg, Color fg) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
  child: Text(
    label,
    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg),
  ),
);
