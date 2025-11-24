import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';

class StarRatingWidget extends StatelessWidget {
  final int rating;
  final double iconSize;

  const StarRatingWidget({
    super.key,
    required this.rating,
    this.iconSize = Spacing.md,
  }) : assert(rating <= 10 && rating >= 0);

  @override
  Widget build(BuildContext context) {
    final fullStar = FaIcon(
      FontAwesomeIcons.solidStar,
      color: Colors.amber,
      size: iconSize,
    );
    final halfStar = FaIcon(
      FontAwesomeIcons.solidStarHalfStroke,
      color: Colors.amber,
      size: iconSize,
    );
    final noStar = FaIcon(
      FontAwesomeIcons.star,
      color: Colors.amber,
      size: iconSize,
    );

    final fullStarCount = (rating / 2).floor();
    final halfStarCount = (rating % 2);
    final noStarCount = 5 - fullStarCount - halfStarCount;

    return Row(
      children: [
        ...List.generate(fullStarCount, (_) => fullStar),
        if (halfStarCount > 0) halfStar,
        ...List.generate(noStarCount, (_) => noStar),
      ],
    );
  }
}
