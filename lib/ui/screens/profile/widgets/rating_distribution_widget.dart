import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/components/star_rating_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

const mockRatings = <int>[2, 0, 2, 4, 4, 8, 7, 5, 4, 2];

class RatingDistributionWidget extends StatelessWidget {
  final List<int> ratings;
  final bool withAverage;

  RatingDistributionWidget({
    super.key,
    this.withAverage = false,
    this.ratings = mockRatings,
  });

  late final averageRating =
      ratings.foldIndexed<double>(
        0,
        (index, acc, value) => acc + ((index / 2) * value),
      ) /
      ratings.sum;

  static const height = BigSpacing.sm;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Spacing.sm,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: .min,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text("Ratings", style: context.fonts.headlineSmall),
            if (withAverage)
              Row(
                spacing: Spacing.xs,
                textBaseline: .alphabetic,
                crossAxisAlignment: .baseline,
                children: [
                  Text(
                    "avg.",
                    style: context.fonts.headlineSmall?.copyWith(
                      color: context.colors.onSurface.withValues(alpha: 0.48),
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    averageRating.toStringAsFixed(2),
                    style: context.fonts.headlineSmall?.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
          ],
        ),
        Row(
          spacing: Spacing.xs,
          crossAxisAlignment: .end,
          children: [
            const FaIcon(
              FontAwesomeIcons.solidStarHalfStroke,
              color: Colors.amber,
              size: Spacing.sm,
            ),
            Expanded(child: _buildRatings(context)),
            const StarRatingWidget(rating: 10, iconSize: Spacing.sm),
          ],
        ),
      ],
    );
  }

  Widget _buildRatings(BuildContext context) {
    if (ratings.isEmpty) return const SizedBox.shrink();
    final maxRatings = ratings.reduce(max);

    return Row(
      spacing: Spacing.xxs,
      crossAxisAlignment: .end,
      children: ratings
          .map(
            (count) => Expanded(
              child: Container(
                height: (count / maxRatings) * height + 2,
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: Rounding.xxs,
                ),
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}
