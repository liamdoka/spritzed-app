import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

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
                VerticalDivider(color: context.colors.secondary),
                const FaIcon(FontAwesomeIcons.comment, size: Spacing.lg),
                Text("13", style: context.fonts.labelLarge),
                VerticalDivider(color: context.colors.secondary),
                const FaIcon(
                  FontAwesomeIcons.shareFromSquare,
                  size: Spacing.lg,
                ),
                Text("14", style: context.fonts.labelLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
