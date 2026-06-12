import 'package:equatable/equatable.dart';

enum AppSyncStatus { idle, inProgress, success, failure }

class AppSyncState extends Equatable {
  final AppSyncStatus status;
  final String? currentApiQuery;
  final int? lastSyncedItemId;
  final String? errorMessage;

  const AppSyncState({
    this.status = AppSyncStatus.idle,
    this.currentApiQuery,
    this.lastSyncedItemId,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [
    status,
    currentApiQuery,
    lastSyncedItemId,
    errorMessage,
  ];
}
