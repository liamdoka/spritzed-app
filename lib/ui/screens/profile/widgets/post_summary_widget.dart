import 'package:flutter/material.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/components/star_rating_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/nullable_extensions.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class PostSummaryWidget extends StatelessWidget {
  final PostModel post;
  final int index;
  const PostSummaryWidget({super.key, required this.post, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(vertical: Spacing.xxs),
      child: Row(
        spacing: Spacing.md,
        textBaseline: .alphabetic,
        crossAxisAlignment: .baseline,
        children: [
          if (post.fragrance != null)
            Expanded(
              child: Wrap(
                spacing: Spacing.xxs,
                children: [
                  if (post.content.isNullOrEmpty)
                    Text("You rated", style: context.fonts.labelLarge)
                  else
                    Text("You reviewed", style: context.fonts.labelLarge),

                  Text(
                    post.fragrance!.name,
                    style: context.fonts.labelLarge?.copyWith(
                      fontWeight: .bold,
                    ),
                  ),

                  RichText(
                    text: TextSpan(
                      style: context.fonts.labelLarge,
                      children: [
                        const TextSpan(text: "by\u00A0"),
                        TextSpan(
                          text: post.fragrance!.house,
                          style: context.fonts.labelLarge?.copyWith(
                            fontWeight: .bold,
                            color: context.colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          if (post.rating != null)
            StarRatingWidget(rating: post.rating!, iconSize: Spacing.sm),

          Text(
            "52m ago",
            style: context.fonts.labelSmall?.copyWith(
              color: context.colors.onSurface.withValues(alpha: 0.48),
            ),
            textAlign: .end,
          ),
        ],
      ),
    );
  }
}
