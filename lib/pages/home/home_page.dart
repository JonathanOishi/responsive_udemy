import 'package:flutter/material.dart';
import 'package:responsive_udemy/breakpoints.dart';
import 'package:responsive_udemy/pages/home/widgets/app_bar/mobile_app_bar.dart';
import 'package:responsive_udemy/pages/home/widgets/app_bar/web_app_bar.dart';
import 'package:responsive_udemy/pages/home/widgets/sections/top_sections.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          appBar: constraints.maxWidth < mobileBreakPoint
              ? PreferredSize(
                  preferredSize: Size(double.infinity, 56),
                  child: MobileAppBar(),
                )
              : PreferredSize(
                  preferredSize: Size(double.infinity, 72),
                  child: WebAppBar(),
                ),
          drawer: constraints.maxWidth < mobileBreakPoint ? Drawer() : null,
          body: Align(
            alignment: AlignmentGeometry.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 1400),
              child: TopSections(),
            ),
          ),
        );
      },
    );
  }
}
