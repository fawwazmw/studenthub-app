import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:studenthub_app/features/saber_editor/components/canvas/save_indicator.dart';
import 'package:studenthub_app/features/saber_editor/components/navbar/horizontal_navbar.dart';
import 'package:studenthub_app/features/saber_editor/components/navbar/vertical_navbar.dart';
import 'package:studenthub_app/features/saber_editor/data/prefs.dart';
import 'package:studenthub_app/features/saber_editor/data/routes.dart';
import 'package:studenthub_app/features/saber_editor/pages/home/home.dart';
import 'package:studenthub_app/features/saber_editor/pages/home/whiteboard.dart';
import 'package:studenthub_app/features/saber_editor/stubs/stow_codecs_stub.dart';

class ResponsiveNavbar extends StatefulWidget {
  const ResponsiveNavbar({
    super.key,
    required this.body,
    this.selectedIndex = 0,
  });

  final Widget body;
  final int selectedIndex;

  @override
  State<ResponsiveNavbar> createState() => _ResponsiveNavbarState();

  static bool isLargeScreen = true;
}

class _ResponsiveNavbarState extends State<ResponsiveNavbar> {
  @override
  void initState() {
    stows.locale.addListener(onChange);
    stows.layoutSize.addListener(onChange);
    super.initState();
  }

  void onChange() {
    setState(() {});
  }

  void onDestinationSelected(int index) {
    if (index == widget.selectedIndex) return;

    // if on whiteboard, check if saved
    final whiteboardPath = pathToFunction(RoutePaths.home)(
        {'subpage': HomePage.whiteboardSubpage});
    if (HomeRoutes.getRoute(widget.selectedIndex) == whiteboardPath) {
      final savingState = Whiteboard.savingState;
      switch (savingState) {
        case null:
        case SavingState.saved:
          break;
        case SavingState.waitingToSave:
          Whiteboard.triggerSave();
          return;
        case SavingState.saving:
          return;
      }
    }

    context.go(HomeRoutes.getRoute(index));
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveNavbar.isLargeScreen = switch (stows.layoutSize.value) {
      LayoutSize.auto => MediaQuery.sizeOf(context).width >= 600,
      LayoutSize.phone => false,
      LayoutSize.tablet => true,
    };

    if (ResponsiveNavbar.isLargeScreen) {
      return Scaffold(
        body: Row(children: [
          IntrinsicWidth(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: VerticalNavbar(
                destinations: HomeRoutes.navigationRailDestinations,
                selectedIndex: widget.selectedIndex,
                onDestinationSelected: onDestinationSelected,
              ),
            ),
          ),
          Expanded(child: widget.body),
        ]),
      );
    } // else mobile

    return Scaffold(
      body: widget.body,
      bottomNavigationBar: HorizontalNavbar(
        destinations: HomeRoutes.navigationDestinations,
        selectedIndex: widget.selectedIndex,
        onDestinationSelected: onDestinationSelected,
      ),
    );
  }

  @override
  void dispose() {
    stows.locale.removeListener(onChange);
    stows.layoutSize.removeListener(onChange);
    super.dispose();
  }
}

enum LayoutSize {
  auto,
  phone,
  tablet;

  static const codec = EnumCodec(values);
}
