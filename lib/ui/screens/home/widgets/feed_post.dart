import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/components/star_rating_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class FeedPost extends StatelessWidget {
  final PostModel post;
  final int index;

  const FeedPost({super.key, required this.post, required this.index});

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
                child: Padding(
                  padding: const .all(Spacing.sm),
                  child: ClipRRect(
                    borderRadius: Rounding.sm,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.asset(
                        post.fragrance?.imagePath ??
                            (index.isEven
                                ? "assets/images/jo-malone.webp"
                                : "assets/images/korres.webp"),
                      ),
                    ),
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
                      if (post.rating case final rating?)
                        StarRatingWidget(rating: rating),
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
