import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/domain/models/fragrance.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/components/star_rating_widget.dart';
import 'package:spritzed_app/ui/screens/fragrance_details/widgets/fragrance_notes_widget.dart';
import 'package:spritzed_app/ui/screens/profile/widgets/rating_distribution_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class FragranceDetailsScreen extends StatefulWidget {
  static const FragranceModel fragrance = .mock;
  const FragranceDetailsScreen({super.key});

  static const divider = Divider(height: BigSpacing.xs);

  @override
  State<FragranceDetailsScreen> createState() => _FragranceDetailsScreenState();
}

class _FragranceDetailsScreenState extends State<FragranceDetailsScreen> {
  bool isWishlisted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AutoLeadingButton(),
        title: Text(
          FragranceDetailsScreen.fragrance.name,
          style: context.fonts.headlineMedium?.copyWith(fontSize: 20),
          overflow: .ellipsis,
        ),
        scrolledUnderElevation: 0,
        backgroundColor: context.colors.surface,
        actionsPadding: const .only(right: Spacing.sm),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.shareNodes, size: Spacing.md),
            onPressed: () {},
          ),
          IconButton(
            icon: isWishlisted
                ? const FaIcon(
                    FontAwesomeIcons.heartCircleCheck,
                    size: Spacing.lg,
                  )
                : const FaIcon(FontAwesomeIcons.heart, size: Spacing.lg),
            onPressed: () => setState(() {
              isWishlisted = !isWishlisted;
            }),
          ),
        ],
      ),
      backgroundColor: context.colors.surfaceContainerLowest,
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const .all(Spacing.xl),
            sliver: SliverList.list(
              children: [
                _buildTitleCard(context),
                FragranceDetailsScreen.divider,
                FragranceNotesWidget(
                  notesModel: FragranceDetailsScreen.fragrance.notes,
                ),
                FragranceDetailsScreen.divider,
                RatingDistributionWidget(withAverage: true),
                const SizedBox(height: Spacing.xl),
                _buildYourRating(context),
                const SizedBox(height: Spacing.xl),
              ],
            ),
          ),

          // TODO: Main Accords a la fragrantica
          // TODO: masculine - feminine - unisex
          // TODO: summer - autumn - winter - spring
          // TODO: popular comments
        ],
      ),
    );
  }

  Widget _buildTitleCard(BuildContext context) {
    return Column(
      spacing: Spacing.xl,
      children: [
        Row(
          crossAxisAlignment: .end,
          spacing: Spacing.xs,
          children: [
            Flexible(
              flex: 2,
              child: Image.asset(
                FragranceDetailsScreen.fragrance.imagePath ??
                    "assets/images/jo-malone.webp",
              ),
            ),
            Flexible(
              flex: 3,
              child: Column(
                spacing: Spacing.xxs,
                crossAxisAlignment: .stretch,
                children: [
                  Text(
                    FragranceDetailsScreen.fragrance.house,
                    style: context.fonts.headlineSmall?.copyWith(
                      color: context.colors.primary,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    FragranceDetailsScreen.fragrance.name,
                    style: context.fonts.headlineLarge,
                  ),

                  Row(
                    spacing: Spacing.sm,
                    textBaseline: .alphabetic,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    children: [
                      const StarRatingWidget(rating: 8, iconSize: Spacing.sm),
                      Text(
                        "4.1  (84 reviews)",
                        style: context.fonts.labelSmall?.copyWith(
                          color: context.colors.onSurface.withValues(
                            alpha: 0.56,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Text(
          "The essence of autumn. "
          "The sensuous freshness of just-ripe pears is wrapped in a bouquet of white freesias, and mellowed by amber, patchouli and woods. "
          "Luscious and golden.",
          style: context.fonts.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildYourRating(BuildContext context) {
    return Container(
      padding: const .all(Spacing.sm),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainer,
        borderRadius: Rounding.sm,
      ),
      child: Column(
        children: [
          Row(
            spacing: Spacing.md,
            crossAxisAlignment: .end,
            children: [
              CircleAvatar(child: Image.network(UserModel.mock.imageUrl!)),
              Expanded(
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .stretch,
                  children: [
                    Row(
                      spacing: Spacing.xxs,
                      children: [
                        Text(
                          "You",
                          style: context.fonts.labelLarge?.copyWith(
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "rated this fragrance",
                          style: context.fonts.labelLarge,
                        ),

                        const Spacer(),
                        const StarRatingWidget(rating: 5),
                      ],
                    ),
                    Text("2h ago", style: context.fonts.labelMedium),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
