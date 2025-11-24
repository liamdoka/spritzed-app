import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/domain/models/fragrance.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/router/router.gr.dart';
import 'package:spritzed_app/ui/screens/profile/widgets/post_summary_widget.dart';
import 'package:spritzed_app/ui/screens/profile/widgets/profile_button.dart';
import 'package:spritzed_app/ui/screens/profile/widgets/rating_distribution_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  final UserModel user;
  const ProfileScreen({super.key, this.user = UserModel.mock});

  static const divider = Divider(height: BigSpacing.xs);

  @override
  Widget build(BuildContext context) {
    final viewportSize = MediaQuery.sizeOf(context);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: Colors.transparent,
          systemOverlayStyle: .dark,
          forceMaterialTransparency: true,
          title: Text("Profile", style: context.fonts.headlineLarge),
          actionsPadding: const .symmetric(horizontal: Spacing.sm),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const FaIcon(FontAwesomeIcons.gear),
            ),
          ],
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const .symmetric(horizontal: Spacing.xl),
            child: SizedBox(
              height: max(viewportSize.height / 4, 256),
              child: Column(
                mainAxisAlignment: .center,
                spacing: Spacing.lg,
                children: [
                  CircleAvatar(
                    radius: BigSpacing.xs,
                    backgroundColor: context.colors.primary,
                    child: user.imageUrl != null
                        ? Image.network(user.imageUrl!)
                        : const FaIcon(FontAwesomeIcons.person),
                  ),
                  Text(
                    user.displayName,
                    style: context.fonts.titleLarge?.copyWith(
                      fontWeight: .bold,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: .center,
                    spacing: Spacing.sm,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: .end,
                          children: [
                            Container(
                              padding: const .symmetric(
                                horizontal: Spacing.sm,
                                vertical: Spacing.xs,
                              ),
                              decoration: BoxDecoration(
                                // color: context.colors.surface,
                                border: .all(
                                  color: context.colors.primary,
                                  width: 2,
                                ),
                                borderRadius: Rounding.sm,
                              ),
                              child: Row(
                                spacing: Spacing.sm,
                                children: [
                                  Text(
                                    "Friends",
                                    style: context.fonts.labelLarge?.copyWith(
                                      color: context.colors.secondary,
                                    ),
                                  ),
                                  Text(
                                    "12",
                                    style: context.fonts.titleMedium?.copyWith(
                                      color: context.colors.primary,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              padding: const .symmetric(
                                horizontal: Spacing.sm,
                                vertical: Spacing.xs,
                              ),
                              decoration: BoxDecoration(
                                // color: context.colors.surface,
                                border: .all(
                                  color: context.colors.primary,
                                  width: 2,
                                ),
                                borderRadius: Rounding.sm,
                              ),
                              child: Row(
                                spacing: Spacing.sm,
                                children: [
                                  Text(
                                    "Ratings",
                                    style: context.fonts.titleSmall?.copyWith(
                                      color: context.colors.secondary,
                                    ),
                                  ),
                                  Text(
                                    "32",
                                    style: context.fonts.titleMedium?.copyWith(
                                      color: context.colors.primary,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        SliverPadding(
          padding: const .symmetric(horizontal: Spacing.xl),
          sliver: SliverList.list(
            children: [
              divider,
              _buildFavoritesSection(context),
              divider,
              RatingDistributionWidget(withAverage: true),
              divider,
              _buildRecentReviewsSection(context),
              divider,
              _buildCollections(context),
            ],
          ),
        ),

        // Nice bit of padding at the bottom of the page.
        const SliverPadding(padding: .all(Spacing.xl)),
      ],
    );
  }

  Widget _buildFavoritesSection(BuildContext context) {
    const favourites = <FragranceModel>[
      .mock,
      FragranceModel(
        id: '2',
        name: 'Bulletproof',
        house: 'Tokyo Milk',
        notes: .mockSimple,
        concentration: .edp,
        imagePath: 'assets/images/tokyomilk.webp',
      ),
      .mockTwo,
      FragranceModel(
        id: '3',
        name: 'Mandarin & Green Tea',
        house: "Acca Kappa",
        notes: .mockSimple,
        concentration: .edp,
        imagePath: 'assets/images/acca-kappa.webp',
      ),
    ];

    return Column(
      spacing: Spacing.sm,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Favourites", style: context.fonts.headlineSmall),
        Row(
          crossAxisAlignment: .start,
          spacing: Spacing.xxs,
          children: favourites
              .map(
                (fragrance) => Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        context.router.push(const FragranceDetailsRoute()),
                    child: FavoriteFragranceWidget(fragrance: fragrance),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildRecentReviewsSection(BuildContext context) {
    return Column(
      spacing: Spacing.sm,
      crossAxisAlignment: .stretch,
      children: [
        Text("Recent Reviews", style: context.fonts.headlineSmall),
        ...List.generate(
          3,
          (index) => PostSummaryWidget(post: .mock, index: index),
        ),
      ],
    );
  }

  Widget _buildCollections(BuildContext context) {
    return Column(
      spacing: Spacing.xxs,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileButton(title: "Fragrances", count: "32", onTap: () {}),
        ProfileButton(title: "Reviews", count: "9", onTap: () {}),
        ProfileButton(title: "Collections", count: "4", onTap: () {}),
        ProfileButton(title: "Wishlist", count: "99+", onTap: () {}),
        ProfileButton(title: "Following", count: "12", onTap: () {}),
        ProfileButton(title: "Followers", count: "13", onTap: () {}),
      ],
    );
  }
}

class FavoriteFragranceWidget extends StatelessWidget {
  final FragranceModel fragrance;
  const FavoriteFragranceWidget({super.key, required this.fragrance});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Spacing.xxs,
      mainAxisAlignment: .start,
      children: [
        SizedBox(
          height: BigSpacing.md,
          child: Align(
            alignment: .bottomCenter,
            child: ClipRRect(
              borderRadius: Rounding.xs,
              child: Image.asset(
                fragrance.imagePath ?? "assets/images/acca-kappa.webp",
              ),
            ),
          ),
        ),
        Text(
          fragrance.name,
          style: context.fonts.labelLarge?.copyWith(fontWeight: .bold),
          textAlign: .center,
        ),
        Text(
          fragrance.house,
          style: context.fonts.labelSmall,
          textAlign: .center,
        ),
      ],
    );
  }
}
