import 'package:equatable/equatable.dart';

sealed class AppSyncEvent extends Equatable {
  const AppSyncEvent();

  @override
  List<Object?> get props => [];
}

class SyncItemRequested extends AppSyncEvent {
  final String apiQuery;

  const SyncItemRequested(this.apiQuery);

  @override
  List<Object?> get props => [apiQuery];
}

class DiscoverItemsRequested extends AppSyncEvent {
  final String itemType;
  final String themeId;

  const DiscoverItemsRequested({required this.itemType, required this.themeId});

  @override
  List<Object?> get props => [itemType, themeId];
}
