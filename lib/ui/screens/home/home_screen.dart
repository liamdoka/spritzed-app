import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/screens/home/widgets/feed_post.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = .new();
  late final ValueNotifier<double> offset;

  @override
  void initState() {
    offset = ValueNotifier<double>(1.0);
    _scrollController.addListener(() {
      offset.value = _scrollController.offset;
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  static const maxHeight = 360.0;
  static const feedHeaderHeight = BigSpacing.xs;
  static const appTitleHeight = BigSpacing.sm;
  static const minHeight = feedHeaderHeight + appTitleHeight;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverAppBar(
          pinned: true,

          systemOverlayStyle: .dark,
          forceMaterialTransparency: true,
          backgroundColor: Colors.transparent,
          title: Text("Spritzed", style: context.fonts.headlineLarge),
          expandedHeight: maxHeight,
          collapsedHeight: appTitleHeight,
          toolbarHeight: appTitleHeight,
          actionsPadding: const .symmetric(horizontal: Spacing.sm),
          actions: [
            // OutlinedButton.icon(
            //   style: FilledButton.styleFrom(
            //     foregroundColor: context.colors.onSurface,
            //   ),
            //   label: const Text("Search"),
            //   icon: const FaIcon(
            //     FontAwesomeIcons.magnifyingGlass,
            //     size: Spacing.md,
            //   ),
            //   onPressed: () {},
            // ),
          ],
          flexibleSpace: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colors.primaryContainer,
                  context.colors.errorContainer,
                  context.colors.tertiaryContainer,
                ],
                begin: .topLeft,
                end: .centerRight,
              ),
            ),
            child: const FlexibleSpaceBar(
              collapseMode: .parallax,
              background: HomeSearchWidget(),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(feedHeaderHeight),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: feedHeaderHeight,
                    padding: const .symmetric(
                      vertical: Spacing.sm,
                      horizontal: Spacing.lg,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const .vertical(top: .circular(Spacing.xl)),
                      color: context.colors.surface,
                      border: .fromLTRB(
                        bottom: .new(color: context.colors.outlineVariant),
                      ),
                    ),
                    child: Text("Feed", style: context.fonts.headlineSmall),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverList.separated(
          separatorBuilder: (_, _) => const Divider(height: Spacing.xxs),
          itemBuilder: (_, _) => const FeedPost(),
          itemCount: 40,
        ),
      ],
    );
  }
}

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

    return Material(
      elevation: 1,
      color: context.colors.onPrimary,
      clipBehavior: .hardEdge,
      shape: RoundedSuperellipseBorder(
        borderRadius: Rounding.lg,
        side: .new(color: context.colors.onPrimary, width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        splashColor: context.colors.secondaryContainer,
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
      ),
    );
  }
}

class HomeSearchWidget extends StatelessWidget {
  const HomeSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(
        horizontal: Spacing.xl,
        vertical: BigSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisAlignment: .spaceEvenly,
        children: [
          // Text("Fragrance City: population you", style: context.fonts.titleSmall, textAlign: .center,),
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

          Row(
            mainAxisAlignment: .center,
            spacing: Spacing.sm,
            children: [
              SearchTypeWidget(
                icon: FontAwesomeIcons.pagelines,
                name: "notes",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.cloud,
                name: "season",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.water,
                name: "style",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.camera,
                name: "photo",
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
