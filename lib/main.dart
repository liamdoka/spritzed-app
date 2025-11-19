import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spritzed_app/ui/router/router.dart';
import 'package:spritzed_app/ui/theme/theme.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      routerConfig: router.config(),
      themeMode: .light,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(lightThemeData),
      darkTheme: buildTheme(darkThemeData),
    );
  }
}
