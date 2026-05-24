import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/entity_repository.dart';
import 'presentation/blocs/collection_cubit.dart';
import 'presentation/screens/collection_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CollectionCubit(EntityRepository())..loadCollection(),
      child: const MaterialApp(
        title: 'Lootree',
        home: CollectionScreen(),
        ),
      );
  }
}