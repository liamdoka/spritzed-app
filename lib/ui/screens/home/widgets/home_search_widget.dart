import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:spritzed_app/ui/components/search_bar_widget.dart';
import 'package:spritzed_app/ui/screens/home/widgets/search_type_widget.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';

class HomeSearchWidget extends StatelessWidget {
  const HomeSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(
        horizontal: Spacing.xl,
        vertical: BigSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisAlignment: .spaceEvenly,
        children: [
          // Text("Fragrance City: population you", style: context.fonts.titleSmall, textAlign: .center,),
          const SearchBarWidget(),

          Row(
            mainAxisAlignment: .center,
            spacing: Spacing.sm,
            children: [
              SearchTypeWidget(
                icon: FontAwesomeIcons.pagelines,
                name: "notes",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.cloud,
                name: "season",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.water,
                name: "style",
                onTap: () {},
              ),
              SearchTypeWidget(
                icon: FontAwesomeIcons.camera,
                name: "photo",
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
