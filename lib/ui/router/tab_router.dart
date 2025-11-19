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
      routes: const [
        HomeRoute(),
        SearchRoute(),
        ActivityRoute(),
        ProfileRoute(),
      ],
      builder: (context, child) => Scaffold(
        // ignore: prefer_const_constructors
        bottomNavigationBar: AppNavigationBar(),
        body: child,
      ),
    );
  }
}

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final tabsRouter = AutoTabsRouter.of(context);
    return NavigationBar(

      height: BigSpacing.sm,
      backgroundColor: context.colors.surface,
      selectedIndex: tabsRouter.activeIndex,
      onDestinationSelected: tabsRouter.setActiveIndex,
      indicatorShape: const RoundedSuperellipseBorder(
        borderRadius: Rounding.lg,
      ),
      destinations: const [
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.house),
          label: "Home",
        ),
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.magnifyingGlass),
          label: "Search",
        ),
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.compass),
          label: "Activity",
        ),
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.user),
          label: "Account",
        ),
      ],
    );
  }
}
