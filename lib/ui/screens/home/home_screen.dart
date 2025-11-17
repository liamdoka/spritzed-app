import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  ValueNotifier<double> offset = ValueNotifier<double>(0);

  @override
  void initState() {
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
  
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
      child: Column(
        spacing: Spacing.xl,
        crossAxisAlignment: .stretch,
        children: [
          SafeArea(
            child: Padding(
              padding: const .all(Spacing.xl),
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                spacing: BigSpacing.xs,
                children: [
                  Text("Spritzed", style: context.fonts.headlineLarge),

                  // TODO: Search bar
                  Material(
                    color: context.colors.surface,
                    borderRadius: Rounding.full,
                    elevation: 1,
                    child: Padding(
                      padding: const .symmetric(
                        horizontal: Spacing.lg,
                        vertical: Spacing.xs,
                      ),
                      child: Row(
                        spacing: Spacing.sm,
                        children: [
                          const FaIcon(
                            FontAwesomeIcons.magnifyingGlass,
                            size: Spacing.md,
                          ),
                          Expanded(
                            child: Text(
                              "Search",
                              style: context.fonts.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  ValueListenableBuilder(
                    valueListenable: offset,
                    builder: (context, offset, constraints) {

                      final height = 96 - (offset * 0.5).clamp(0, 96);

                      return AnimatedOpacity(
                        opacity: (height / 100),
                        duration: .zero,
                        child: SizedBox(
                          child: Row(
                            spacing: Spacing.md,
                            mainAxisAlignment: .center,
                            children: [
                              SearchTypeWidget(
                                icon: FontAwesomeIcons.pagelines,
                                name: "Notes",
                                onTap: () {},
                              ),
                              SearchTypeWidget(
                                icon: FontAwesomeIcons.cloud,
                                name: "Season",
                                onTap: () {},
                              ),
                              SearchTypeWidget(
                                icon: FontAwesomeIcons.water,
                                name: "Style",
                                onTap: () {},
                              ),
                              SearchTypeWidget(
                                icon: FontAwesomeIcons.camera,
                                name: "Photo",
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Container(
              clipBehavior: .hardEdge,
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: const .vertical(
                  top: Radius.circular(BigSpacing.xxs),
                ),
              ),
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Padding(
                      padding: const .only(top: Spacing.lg, left: Spacing.lg),
                      child: Text("Feed", style: context.fonts.headlineSmall),
                    ),
                    const Divider(),
                    const Column(
                      spacing: Spacing.sm,
                      crossAxisAlignment: .stretch,
                      children: [
                        FeedPost(),
                        Divider(height: Spacing.xxs,),
                        FeedPost(),
                        Divider(height: Spacing.xxs,),
                        FeedPost(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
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
      color: context.colors.surface,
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

class FeedPost extends StatelessWidget {
  final PostModel post;
  const FeedPost({super.key, this.post = .mock});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .all(Spacing.sm),
      child: Column(
        spacing: Spacing.xs,
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Row(
            spacing: Spacing.md,
            crossAxisAlignment: .end,
            children: [
              if (post.user.imageUrl case final url?)
                CircleAvatar(child: Image.network(url)),
              Expanded(
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  children: [
                    Row(
                      spacing: Spacing.xxs,
                      children: [
                        Text(
                          post.user.displayName,
                          style: context.fonts.labelLarge?.copyWith(
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "rated a fragrance",
                          style: context.fonts.labelLarge,
                        ),
                      ],
                    ),
                    Text("2h ago", style: context.fonts.labelMedium),
                  ],
                ),
              ),
            ],
          ),

          Row(
            spacing: Spacing.sm,
            crossAxisAlignment: .start,
            children: [
              Flexible(
                flex: 1,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      borderRadius: Rounding.sm,
                      color: Colors.white,
                    ),
                    child: Image.asset("assets/images/perfume.webp"),
                  ),
                ),
              ),
              if (post.fragrance case final fragrance?)
                Flexible(
                  flex: 2,
                  child: Column(
                    spacing: Spacing.xs,
                    mainAxisSize: .min,
                    crossAxisAlignment: .stretch,
                    children: [
                      Row(
                        spacing: Spacing.xs,
                        textBaseline: .alphabetic,
                        crossAxisAlignment: .baseline,
                        children: [
                          Text(
                            fragrance.name,
                            style: context.fonts.titleMedium?.copyWith(
                              fontWeight: .w700,
                            ),
                          ),
                          Text(
                            fragrance.house,
                            style: context.fonts.labelSmall?.copyWith(
                              color: context.colors.secondary,
                            ),
                          ),
                        ],
                      ),
                      if (post.content != null)
                        Text(post.content!, style: context.fonts.bodyMedium),
                    ],
                  ),
                ),
            ],
          ),

          Padding(
            padding: const .symmetric(
              vertical: Spacing.xs,
              horizontal: Spacing.md,
            ),
            child: Row(
              spacing: Spacing.xs,
              children: [
                const FaIcon(FontAwesomeIcons.heart, size: Spacing.lg),
                Text("12", style: context.fonts.labelLarge),
                VerticalDivider(color: context.colors.secondary ),
                const FaIcon(FontAwesomeIcons.comment, size: Spacing.lg),
                Text("13", style: context.fonts.labelLarge),
                VerticalDivider(color: context.colors.secondary ),
                const FaIcon(FontAwesomeIcons.shareFromSquare, size: Spacing.lg),
                Text("14", style: context.fonts.labelLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
