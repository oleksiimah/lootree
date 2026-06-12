import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/catalog_composition.dart';
import '../../../../domain/usecases/catalog/delete_catalog_items_usecase.dart';

enum CatalogItemDetailStatus { initial, loading, success, failure }

class CatalogItemDetailState extends Equatable {
  final CatalogItemDetailStatus status;
  final CatalogItem? item;

  // Previews for the relationship accordions (max 4 items)
  final List<CatalogComposition> consistsOfPreview;
  final List<CatalogComposition> partOfPreview;

  final String? errorMessage;

  // Navigation & Action feedback
  final bool popScreen;
  final CatalogDeleteResult? deleteResult;

  const CatalogItemDetailState({
    this.status = CatalogItemDetailStatus.initial,
    this.item,
    this.consistsOfPreview = const [],
    this.partOfPreview = const [],
    this.errorMessage,
    this.popScreen = false,
    this.deleteResult,
  });

  CatalogItemDetailState copyWith({
    CatalogItemDetailStatus? status,
    CatalogItem? item,
    List<CatalogComposition>? consistsOfPreview,
    List<CatalogComposition>? partOfPreview,
    String? errorMessage,
    bool clearErrorMessage = false,
    bool? popScreen,
    CatalogDeleteResult? deleteResult,
    bool clearDeleteResult = false,
  }) {
    return CatalogItemDetailState(
      status: status ?? this.status,
      item: item ?? this.item,
      consistsOfPreview: consistsOfPreview ?? this.consistsOfPreview,
      partOfPreview: partOfPreview ?? this.partOfPreview,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      popScreen: popScreen ?? this.popScreen,
      deleteResult: clearDeleteResult
          ? null
          : (deleteResult ?? this.deleteResult),
    );
  }

  @override
  List<Object?> get props => [
    status,
    item,
    consistsOfPreview,
    partOfPreview,
    errorMessage,
    popScreen,
    deleteResult,
  ];
}
