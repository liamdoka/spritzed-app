import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const .all(Spacing.xl),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          spacing: Spacing.sm,
          children: [
            Text("Discover", style: context.fonts.headlineLarge),

            // TODO: Search bar
            Material(
              elevation: 1,
              color: context.colors.surface,
              borderRadius: Rounding.full,
              child: Padding(
                padding: const .symmetric(
                  horizontal: Spacing.lg,
                  vertical: Spacing.xs,
                ),
                child: Row(
                  spacing: Spacing.sm,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.magnifyingGlass,
                      size: Spacing.md,
                      color: context.colors.onSurface.withValues(alpha: 0.48),
                    ),
                    Expanded(
                      child: Text(
                        "Search for a fragrance, brand or note...",
                        style: context.fonts.bodyLarge?.copyWith(
                          color: context.colors.onSurface.withValues(
                            alpha: 0.48,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Text(
              "Lorem ipsum dolor ist emakgdlakjfdlkajf;ld fidafda fdo klkfalkf jdaokofm emwfkamoa fkdnaskfjeowa ",
              style: context.fonts.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class ThemePreview extends StatelessWidget {
  const ThemePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const .all(Spacing.sm),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Text("Spritzed", style: context.fonts.headlineLarge),
                Text("Your Account", style: context.fonts.titleLarge),
                Text(
                  "Lorem ipsum dolor sit amet",
                  style: context.fonts.bodyLarge,
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text("FilledButton"),
                ),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text("FilledButton.tonal"),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("ElevatedButton"),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text("OutlinedButton"),
                ),
                TextButton(onPressed: () {}, child: const Text("TextButton")),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @Preview()
  factory ThemePreview.preview() => const ThemePreview();
}
