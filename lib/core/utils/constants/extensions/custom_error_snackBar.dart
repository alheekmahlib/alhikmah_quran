import 'package:alheekmahlib_quran/core/utils/constants/svg_constants.dart';
import 'package:alheekmahlib_quran/core/utils/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

extension CustomErrorSnackBarExtension on BuildContext {
  void showCustomErrorSnackBar(String text, {bool? isDone = false}) {
    final backgroundColor = Theme.of(this).colorScheme.primaryContainer;
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            SvgPicture.asset(
              isDone! ? SvgPath.svgCheckMark : SvgPath.svgAlert,
              height: 25,
              colorFilter: ColorFilter.mode(
                isDone ? Colors.green : Theme.of(this).colorScheme.surface,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(text, style: AppTextStyles.titleMedium()),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
