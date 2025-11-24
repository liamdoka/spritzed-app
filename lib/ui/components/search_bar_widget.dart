import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest.withValues(alpha: 0.56),
        borderRadius: Rounding.full,
        border: .all(color: context.colors.primary, width: 2),
      ),
      padding: const .symmetric(horizontal: Spacing.lg, vertical: Spacing.xs),
      child: Row(
        spacing: Spacing.sm,
        children: [
          FaIcon(
            FontAwesomeIcons.magnifyingGlass,
            size: Spacing.md,
            color: context.colors.primary,
          ),
          Expanded(
            child: Text(
              "Search for a fragrance, brand or note...",
              style: context.fonts.bodyLarge?.copyWith(
                color: context.colors.onSurface.withValues(alpha: 0.48),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
