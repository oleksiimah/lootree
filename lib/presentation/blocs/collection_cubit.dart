import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/entity_repository.dart';
import 'collection_state.dart';

class CollectionCubit extends Cubit<CollectionState> {
  final EntityRepository repository;

  CollectionCubit(this.repository) : super(CollectionInitial());

  Future<void> loadCollection() async {
    try {
      emit(CollectionLoading());

      final nodes = await repository.getAllNodes();
      emit(CollectionLoaded(nodes));
      
    } catch (e) {
      emit(CollectionError(e.toString()));
    }
  }
}