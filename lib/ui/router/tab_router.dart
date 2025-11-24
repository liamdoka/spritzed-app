import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/router/router.gr.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class AppTabsScreen extends StatelessWidget {
  const AppTabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      duration: .zero,
      homeIndex: 0,
      routes: [
        const HomeRoute(),
        const SearchRoute(),
        const ActivityRoute(),
        ProfileRoute(user: .mockTwo),
      ],
      builder: (context, child) => Scaffold(
        backgroundColor: context.colors.surfaceContainerLowest,
        // ignore: prefer_const_constructors
        bottomNavigationBar: AppNavigationBar(),
        body: child,
      ),
    );
  }
}

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  static const iconSize = Spacing.lg;
  static const height = BigSpacing.sm;

  @override
  Widget build(BuildContext context) {
    final tabsRouter = AutoTabsRouter.of(context);
    return DecoratedBox(
      position: .foreground,
      decoration: BoxDecoration(
        border: .fromLTRB(top: .new(color: context.colors.surfaceContainerLow)),
      ),
      child: NavigationBar(
        labelBehavior: .alwaysShow,
        height: height,
        backgroundColor: context.colors.surface,
        selectedIndex: tabsRouter.activeIndex,
        labelTextStyle: .all(
          context.fonts.labelSmall?.copyWith(fontWeight: .bold),
        ),
        onDestinationSelected: tabsRouter.setActiveIndex,
        destinations: const [
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.house, size: iconSize),
            label: "Home",
          ),
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.magnifyingGlass, size: iconSize),
            label: "Search",
          ),
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.compass, size: iconSize),
            label: "Activity",
          ),
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.user, size: iconSize),
            label: "Account",
          ),
        ],
      ),
    );
  }
}
