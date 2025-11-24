import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:spritzed_app/domain/models/user.dart';
import 'package:spritzed_app/ui/screens/home/widgets/feed_post.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          pinned: true,
          systemOverlayStyle: .dark,
          scrolledUnderElevation: 0,
          backgroundColor: context.colors.surfaceContainerLowest,
          toolbarHeight: BigSpacing.sm,
          title: Text("Activity", style: context.fonts.headlineLarge),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: "Friends"),
              Tab(text: "Following"),
              Tab(text: "You"),
              Tab(text: "Popular"),
            ],
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFeedList([
            PostModel.mock,
            PostModel.mockTwo,
            PostModel.mockThree,
            PostModel.mockFour,
            PostModel.mockFive,
            PostModel.mockSix,
          ]),
          _buildFeedList([
            PostModel.mockThree,
            PostModel.mockFour,
            PostModel.mockFive,
          ]),
          _buildFeedList([PostModel.mock, PostModel.mockSix]),
          _buildFeedList([
            PostModel.mockTwo,
            PostModel.mockSix,
            PostModel.mockThree,
          ]),
        ],
      ),
    );
  }

  Widget _buildFeedList(List<PostModel> posts) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: posts.length,
      separatorBuilder: (_, _) => const Divider(height: Spacing.xxs),
      itemBuilder: (context, index) {
        return FeedPost(index: index, post: posts[index]);
      },
    );
  }
}
