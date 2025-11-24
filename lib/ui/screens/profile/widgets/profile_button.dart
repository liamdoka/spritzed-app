import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class ProfileButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  final String count;
  const ProfileButton({
    super.key,
    this.onTap,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      iconAlignment: .end,
      icon: const FaIcon(FontAwesomeIcons.chevronRight, size: Spacing.sm),
      label: Row(
        spacing: Spacing.xl,
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            title,
            style: context.fonts.labelLarge?.copyWith(
              fontWeight: .bold,
              color: context.colors.primary,
            ),
          ),

          const Expanded(child: Divider()),

          Padding(
            padding: const .only(right: Spacing.xs),
            child: Text(count),
          ),
        ],
      ),
    );
  }
}
