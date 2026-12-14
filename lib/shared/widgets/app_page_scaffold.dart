import 'package:flutter/material.dart';

// ...existing code...
import '../../core/providers/drawer_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'liquid_background.dart';

class AppPageScaffold extends ConsumerWidget {
  const AppPageScaffold({super.key, required this.title, required this.builder, this.actions});

  final String title;
  final Widget Function(BuildContext context) builder;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            final canPop = Navigator.of(context).canPop();
            if (canPop) {
              return IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).maybePop(),
              );
            }
            return IconButton(
              icon: const Icon(Icons.menu_rounded),
              onPressed: () => ref.read(drawerProvider.notifier).toggle(),
            );
          },
        ),
        title: Text(title),
        actions: actions,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LiquidBackground(),
          SafeArea(
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24), child: builder(context)),
          ),
        ],
      ),
    );
  }
}
