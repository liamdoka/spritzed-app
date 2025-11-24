// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:spritzed_app/domain/models/user.dart' as _i9;
import 'package:spritzed_app/ui/router/tab_router.dart' as _i2;
import 'package:spritzed_app/ui/screens/activity/activity_screen.dart' as _i1;
import 'package:spritzed_app/ui/screens/fragrance_details/fragrance_details_screen.dart'
    as _i3;
import 'package:spritzed_app/ui/screens/home/home_screen.dart' as _i4;
import 'package:spritzed_app/ui/screens/profile/profile_screen.dart' as _i5;
import 'package:spritzed_app/ui/screens/search/search_screen.dart' as _i6;

/// generated route for
/// [_i1.ActivityScreen]
class ActivityRoute extends _i7.PageRouteInfo<void> {
  const ActivityRoute({List<_i7.PageRouteInfo>? children})
    : super(ActivityRoute.name, initialChildren: children);

  static const String name = 'ActivityRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i1.ActivityScreen();
    },
  );
}

/// generated route for
/// [_i2.AppTabsScreen]
class AppTabsRoute extends _i7.PageRouteInfo<void> {
  const AppTabsRoute({List<_i7.PageRouteInfo>? children})
    : super(AppTabsRoute.name, initialChildren: children);

  static const String name = 'AppTabsRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppTabsScreen();
    },
  );
}

/// generated route for
/// [_i3.FragranceDetailsScreen]
class FragranceDetailsRoute extends _i7.PageRouteInfo<void> {
  const FragranceDetailsRoute({List<_i7.PageRouteInfo>? children})
    : super(FragranceDetailsRoute.name, initialChildren: children);

  static const String name = 'FragranceDetailsRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.FragranceDetailsScreen();
    },
  );
}

/// generated route for
/// [_i4.HomeScreen]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeScreen();
    },
  );
}

/// generated route for
/// [_i5.ProfileScreen]
class ProfileRoute extends _i7.PageRouteInfo<ProfileRouteArgs> {
  ProfileRoute({
    _i8.Key? key,
    _i9.UserModel user = _i9.UserModel.mock,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         ProfileRoute.name,
         args: ProfileRouteArgs(key: key, user: user),
         initialChildren: children,
       );

  static const String name = 'ProfileRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileRouteArgs>(
        orElse: () => const ProfileRouteArgs(),
      );
      return _i5.ProfileScreen(key: args.key, user: args.user);
    },
  );
}

class ProfileRouteArgs {
  const ProfileRouteArgs({this.key, this.user = _i9.UserModel.mock});

  final _i8.Key? key;

  final _i9.UserModel user;

  @override
  String toString() {
    return 'ProfileRouteArgs{key: $key, user: $user}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileRouteArgs) return false;
    return key == other.key && user == other.user;
  }

  @override
  int get hashCode => key.hashCode ^ user.hashCode;
}

/// generated route for
/// [_i6.SearchScreen]
class SearchRoute extends _i7.PageRouteInfo<void> {
  const SearchRoute({List<_i7.PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.SearchScreen();
    },
  );
}
