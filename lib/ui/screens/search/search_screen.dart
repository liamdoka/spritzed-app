import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: BigSpacing.xxs,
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

              Column(
                spacing: Spacing.xs,
                crossAxisAlignment: .stretch,
                children: [
                  Text(
                    "Browse by season",
                    style: context.fonts.titleLarge?.copyWith(fontWeight: .w500),
                  ),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    crossAxisSpacing: Spacing.md,
                    mainAxisSpacing: Spacing.md,
                    children: [
                      SeasonGridTile(
                        onTap: () {},
                        colors: [Colors.pink.shade50, Colors.red.shade100],
                        title: "Summer",
                      ),
                      SeasonGridTile(
                        onTap: () {},
                        colors: [Colors.amber.shade100, Colors.orange.shade200],
                        title: "Autumn",
                      ),
                      SeasonGridTile(
                        onTap: () {},
                        colors: [Colors.lightGreen.shade100, Colors.green.shade200],
                        title: "Spring",
                      ),
                      SeasonGridTile(
                        onTap: () {},
                        colors: [Colors.lightBlue.shade50, Colors.blue.shade100],
                        title: "Winter",
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SeasonGridTile extends StatelessWidget {
  final VoidCallback onTap;
  final List<Color> colors;
  final String title;

  const SeasonGridTile({
    super.key,
    required this.onTap,
    required this.colors,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GestureDetector(
        onTap: onTap,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            gradient: RadialGradient(
              colors: colors
                  .map(
                    (color) =>
                        HSLColor.fromColor(color).withSaturation(0.8).toColor(),
                  )
                  .toList(),
              radius: 1.2,
              focal: .topCenter,
            ),
            shape: const RoundedSuperellipseBorder(borderRadius: Rounding.xl),
          ),
          child: Center(
            child: Text(
              title,
              style: context.fonts.headlineSmall?.copyWith(
                color: context.colors.onPrimaryContainer.withValues(alpha: 0.8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
