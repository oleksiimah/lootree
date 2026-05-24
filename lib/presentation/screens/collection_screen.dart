import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/collection_cubit.dart';
import '../blocs/collection_state.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text ('Моя колекція'),
      ),
      body: BlocBuilder<CollectionCubit, CollectionState>(
        builder: (context, state) {
          if (state is CollectionLoading) {
            return const Center (child: CircularProgressIndicator());
          }
          if (state is CollectionLoaded) {
            return Center(child:  Text('Знайдено: ${state.nodes.length}'));
          }
        return const SizedBox();
        }
        ),
    );
  }
}