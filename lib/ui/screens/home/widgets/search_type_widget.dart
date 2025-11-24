import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class SearchTypeWidget extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const SearchTypeWidget({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width / 6;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: Rounding.sm,
        color: Colors.white.withValues(alpha: 0.56),
      ),
      child: SizedBox.square(
        dimension: width,
        child: Padding(
          padding: const .all(Spacing.xs),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Expanded(child: Center(child: FaIcon(icon))),
              Text(name, style: context.fonts.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}
