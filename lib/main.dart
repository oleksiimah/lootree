import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'presentation/blocs/app_sync/app_sync_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize all dependencies via the DI container
  final dependencies = await initDependencies();

  runApp(MyApp(dependencies: dependencies));
}

class MyApp extends StatelessWidget {
  final AppDependencies dependencies;

  const MyApp({super.key, required this.dependencies});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppSyncBloc>(
          create: (_) => AppSyncBloc(
            dependencies.syncUseCase,
            dependencies.importNewCatalogItemsUseCase,
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Lootree',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        // Pass dependencies to initialize the router
        routerConfig: createAppRouter(dependencies),
      ),
    );
  }
}
