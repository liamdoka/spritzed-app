import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:spritzed_app/domain/models/fragrance.dart';
import 'package:spritzed_app/ui/components/search_bar_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          systemOverlayStyle: .dark,
          backgroundColor: Colors.transparent,
          scrolledUnderElevation: 0,
          toolbarHeight: BigSpacing.sm,
          title: Text("Discover", style: context.fonts.headlineLarge),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const .symmetric(horizontal: Spacing.xl),
            child: Column(
              spacing: Spacing.xs,
              crossAxisAlignment: .stretch,
              children: [
                const SearchBarWidget(),
                const SizedBox(height: Spacing.xl),
                Text("Popular now", style: context.fonts.headlineSmall),
                const SizedBox(height: Spacing.xxs),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Spacing.xl),
              children: [
                const PopularFragranceCard(fragrance: FragranceModel.mock),
                const SizedBox(width: Spacing.sm),
                const PopularFragranceCard(fragrance: FragranceModel.mockTwo),
                const SizedBox(width: Spacing.sm),
                const PopularFragranceCard(fragrance: FragranceModel.mockThree),
                const SizedBox(width: Spacing.sm),
                const PopularFragranceCard(fragrance: FragranceModel.mockFour),
                const SizedBox(width: Spacing.sm),
                SeeAllButton(onTap: () {}),
              ],
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: Spacing.xl)),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.xl),
            child: Text("Search by season", style: context.fonts.headlineSmall),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: Spacing.xs)),

        SliverPadding(
          padding: const .symmetric(horizontal: Spacing.xl),
          sliver: SliverGrid.count(
            crossAxisCount: 2,
            crossAxisSpacing: Spacing.xs,
            mainAxisSpacing: Spacing.xs,
            childAspectRatio: 2,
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
        ),

        const SliverToBoxAdapter(child: SizedBox(height: Spacing.sm)),

        SliverToBoxAdapter(
          child: Padding(
            padding: const .symmetric(
              horizontal: Spacing.xl,
              vertical: Spacing.sm,
            ),
            child: Text("Search by accord", style: context.fonts.headlineSmall),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.xl),
          sliver: SliverGrid.count(
            crossAxisCount: 4,
            crossAxisSpacing: Spacing.xs,
            mainAxisSpacing: Spacing.xs,
            childAspectRatio: 2,
            children: [
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.purple.shade200, Colors.purple.shade400],
                title: "Floral",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.brown.shade200, Colors.brown.shade400],
                title: "Woody",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.blue.shade200, Colors.blue.shade400],
                title: "Fresh",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.orange.shade200, Colors.orange.shade400],
                title: "Oriental",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.pink.shade200, Colors.pink.shade400],
                title: "Fruity",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.red.shade200, Colors.red.shade400],
                title: "Spicy",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.yellow.shade400, Colors.yellow.shade500],
                title: "Citrus",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.teal.shade200, Colors.teal.shade400],
                title: "Aquatic",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.green.shade200, Colors.green.shade400],
                title: "Green",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.amber.shade200, Colors.amber.shade400],
                title: "Gourmand",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.indigo.shade200, Colors.indigo.shade400],
                title: "Aromatic",
              ),
              FragranceTypeTile(
                onTap: () {},
                colors: [Colors.blueGrey.shade200, Colors.blueGrey.shade400],
                title: "Leather",
              ),
            ],
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: BigSpacing.xxs)),
      ],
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
    return GestureDetector(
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
            radius: 1,
            focal: .topCenter,
          ),
          shape: const RoundedSuperellipseBorder(borderRadius: Rounding.md),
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
    );
  }
}

class FragranceTypeTile extends StatelessWidget {
  final VoidCallback onTap;
  final List<Color> colors;
  final String title;

  const FragranceTypeTile({
    super.key,
    required this.onTap,
    required this.colors,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    const double borderWidth = 2;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: .topLeft,
            end: .bottomRight,
          ),
          borderRadius: Rounding.md,
        ),
        padding: const .all(borderWidth),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(Spacing.md - borderWidth),
          ),
          child: Center(
            child: Text(
              title,
              style: context.fonts.titleSmall?.copyWith(
                fontWeight: .bold,
                color: context.colors.onSurface.withValues(alpha: 0.80),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PopularFragranceCard extends StatelessWidget {
  final FragranceModel fragrance;

  const PopularFragranceCard({super.key, required this.fragrance});

  @override
  Widget build(BuildContext context) {
    return SearchScreenCard(
      title: fragrance.name,
      subtitle: fragrance.house,
      child: Padding(
        padding: const .all(Spacing.sm),
        child: Image.asset(fragrance.imagePath ?? "", fit: .contain),
      ),
    );
  }
}

class SeeAllButton extends StatelessWidget {
  final VoidCallback onTap;

  const SeeAllButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SearchScreenCard(
      onTap: onTap,
      title: "",
      subtitle: "",
      child: Text(
        "See all",
        style: context.fonts.titleMedium?.copyWith(
          color: context.colors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class SearchScreenCard extends StatelessWidget {
  final Widget child;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const SearchScreenCard({
    super.key,
    required this.child,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: Rounding.md,
                  border: Border.all(color: context.colors.primary, width: 2),
                ),
                child: Center(child: child),
              ),
            ),
          ),
          const SizedBox(height: Spacing.xs),
          Text(
            title,
            style: context.fonts.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            subtitle,
            style: context.fonts.labelSmall?.copyWith(
              color: context.colors.secondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
