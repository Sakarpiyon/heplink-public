
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_side_drawer.dart';
import '../../shared/widgets/glass_container.dart';
import '../../core/providers/drawer_provider.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index, BuildContext navContext) {
    if (index == 0) {
      ref.read(drawerProvider.notifier).toggle();
      return;
    }
    final branchIndex = index - 1;
    widget.shell.goBranch(
      branchIndex,
      initialLocation: branchIndex == widget.shell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final destinations = [
      _Destination(label: l10n.navMenu, icon: Icons.menu_rounded, selectedIcon: Icons.menu_open_rounded),
      _Destination(label: l10n.shellHome, icon: Icons.blur_on_outlined, selectedIcon: Icons.blur_on),
      _Destination(label: l10n.shellScan, icon: Icons.center_focus_strong_outlined, selectedIcon: Icons.center_focus_strong),
      _Destination(label: l10n.shellHistory, icon: Icons.history, selectedIcon: Icons.history_rounded),
      _Destination(label: l10n.shellCreator, icon: Icons.workspace_premium_outlined, selectedIcon: Icons.workspace_premium),
      _Destination(label: l10n.shellProfile, icon: Icons.person_outline, selectedIcon: Icons.person),
    ];

    final screenWidth = MediaQuery.of(context).size.width;
  final drawerWidth = screenWidth * 0.5; // increased to 1/2 width (user requested 2x current)
    final isOpen = ref.watch(drawerProvider);

    // Drive the animation controller when the provider changes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isOpen) _controller.forward(); else _controller.reverse();
    });

    return Stack(
      children: [
        // Main scaffold at bottom
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = Curves.easeOut.transform(_controller.value);
            final slide = drawerWidth * 0.65 * t;
            final scale = 1.0 - (0.06 * t);
            return Transform(
              transform: Matrix4.identity()..translate(slide)..scale(scale, scale),
              alignment: Alignment.centerLeft,
              child: child,
            );
          },
          child: Scaffold(
            extendBody: true,
            body: widget.shell,
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: GlassContainer(
                padding: EdgeInsets.zero,
                child: SafeArea(
                  top: false,
                  child: Builder(
                    builder: (navContext) {
                      return NavigationBar(
                        selectedIndex: widget.shell.currentIndex + 1,
                        onDestinationSelected: (index) => _onDestinationSelected(index, navContext),
                        height: 74,
                        destinations: [
                          for (final destination in destinations)
                            NavigationDestination(icon: Icon(destination.icon), selectedIcon: Icon(destination.selectedIcon), label: destination.label),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),

        // Scrim sits above main content but under the drawer so taps outside the drawer close it
        if (isOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: () => ref.read(drawerProvider.notifier).close(),
              child: Container(color: Colors.black26),
            ),
          ),

        // Side panel on top
        AnimatedPositioned(
          duration: const Duration(milliseconds: 260),
          left: isOpen ? 0 : -drawerWidth,
          top: 0,
          bottom: 0,
          width: drawerWidth,
          child: Material(elevation: 8, child: SafeArea(child: AppSideDrawer(onNavigate: () => ref.read(drawerProvider.notifier).close()))),
        ),
      ],
    );
  }
}

class _Destination {
  const _Destination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
