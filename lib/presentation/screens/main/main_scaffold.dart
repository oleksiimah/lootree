import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/app_sync/app_sync_bloc.dart';
import '../../blocs/app_sync/app_sync_state.dart';

/// The root scaffold that wraps the active route with persistent navigation.
class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea prevents UI from bleeding into system status bars
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation Bar
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Navigation Tabs
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(
                          onPressed: () => context.go('/collection'),
                          child: const Text('Collection'),
                        ),
                        TextButton(
                          onPressed: () => context.go('/inventory'),
                          child: const Text('Inventory'),
                        ),
                        TextButton(
                          onPressed: () => context.go('/catalog'),
                          child: const Text('Catalog'),
                        ),
                      ],
                    ),
                  ),

                  // Global Background Sync Indicator
                  BlocBuilder<AppSyncBloc, AppSyncState>(
                    builder: (context, state) {
                      if (state.status == AppSyncStatus.inProgress) {
                        return const Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }
                      // Placeholder to prevent layout shift when indicator disappears
                      return const SizedBox(width: 24);
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1),
            // Main Content Area
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
