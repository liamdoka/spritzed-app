import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/screens/home/widgets/feed_post.dart';
import 'package:spritzed_app/ui/screens/home/widgets/home_search_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final ScrollController _scrollController = .new();
  late final ValueNotifier<double> offset;

  @override
  void initState() {
    offset = ValueNotifier<double>(1.0);
    _scrollController.addListener(() {
      offset.value = _scrollController.offset;
    });
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  static const maxHeight = 360.0;
  static const feedHeaderHeight = BigSpacing.xs;
  static const appTitleHeight = BigSpacing.sm;

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      controller: _scrollController,
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        // HEADING.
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
          actions: [],
          flexibleSpace: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colors.primaryContainer,
                  context.colors.tertiaryContainer,
                  context.colors.secondaryContainer,
                ],
                stops: [.2, .5, 1],
                begin: .topLeft,
                end: .bottomRight,
              ),
            ),
            child: const FlexibleSpaceBar(
              collapseMode: .parallax,
              background: HomeSearchWidget(),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(feedHeaderHeight),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colors.surfaceContainerLowest,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(Spacing.xl),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                labelStyle: context.fonts.titleSmall,
                tabs: const [
                  Tab(text: "For You"),
                  Tab(text: "Following"),
                ],
              ),
            ),
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabController,
        children: [_buildFeedList(), _buildFeedList()],
      ),
    );
  }

  Widget _buildFeedList() {
    const posts = [
      PostModel.mock,
      PostModel.mockTwo,
      PostModel.mockThree,
      PostModel.mockFour,
      PostModel.mockFive,
      PostModel.mockSix,
    ];

    return ListView.separated(
      padding: EdgeInsets.zero,
      separatorBuilder: (_, _) => const Divider(height: Spacing.xxs),
      itemBuilder: (_, index) =>
          FeedPost(index: index, post: posts[index % posts.length]),
      itemCount: 40,
    );
  }
}
