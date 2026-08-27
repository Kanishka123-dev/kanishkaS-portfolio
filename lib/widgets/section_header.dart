import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Every section opens with its own "constructor signature" as an eyebrow —
/// e.g. `AboutSection({required this.focus})` — a structural device that
/// actually means something here: this page is quite literally a tree of
/// named widgets.
class SectionHeader extends StatelessWidget {
  final String signature;
  final String title;
  final bool onPaper;

  const SectionHeader({
    super.key,
    required this.signature,
    required this.title,
    this.onPaper = false,
  });

  @override
  Widget build(BuildContext context) {
    final primary = onPaper ? AppColors.textInk : AppColors.textPrimary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          signature,
          style: AppText.mono.copyWith(fontSize: 13, color: AppColors.teal),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: AppText.heading.copyWith(
            fontSize: context.isMobile ? 28 : 36,
            color: primary,
          ),
        ),
      ],
    );
  }
}
