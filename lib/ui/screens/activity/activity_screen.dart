import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

@RoutePage()
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const .all(Spacing.xl),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [Text("Activity", style: context.fonts.headlineLarge)],
        ),
      ),
    );
  }
}
