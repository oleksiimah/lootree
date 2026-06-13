import 'package:equatable/equatable.dart';
import '../../../../domain/entities/catalog_item.dart';

sealed class CatalogItemFormEvent extends Equatable {
  const CatalogItemFormEvent();

  @override
  List<Object?> get props => [];
}

/// Initializes the form. If [item] is provided, it's Edit mode. Otherwise, Create mode.
class CatalogItemFormInitialized extends CatalogItemFormEvent {
  final CatalogItem? item;

  const CatalogItemFormInitialized({this.item});

  @override
  List<Object?> get props => [item];
}

/// Updates the item name in the state.
class CatalogItemFormNameChanged extends CatalogItemFormEvent {
  final String name;

  const CatalogItemFormNameChanged(this.name);

  @override
  List<Object?> get props => [name];
}

/// Updates the item code in the state (only relevant for custom manual items).
class CatalogItemFormCodeChanged extends CatalogItemFormEvent {
  final String code;

  const CatalogItemFormCodeChanged(this.code);

  @override
  List<Object?> get props => [code];
}

/// Updates the photo URL (simple text input for now).
class CatalogItemFormPhotoUrlChanged extends CatalogItemFormEvent {
  final String photoUrl;

  const CatalogItemFormPhotoUrlChanged(this.photoUrl);

  @override
  List<Object?> get props => [photoUrl];
}

/// Updates the list of tags.
class CatalogItemFormTagsChanged extends CatalogItemFormEvent {
  final List<String> tags;

  const CatalogItemFormTagsChanged(this.tags);

  @override
  List<Object?> get props => [tags];
}

/// Updates finance fields.
class CatalogItemFormPricesChanged extends CatalogItemFormEvent {
  final int? defaultPurchasePrice;
  final int? defaultSellPrice;

  const CatalogItemFormPricesChanged({
    this.defaultPurchasePrice,
    this.defaultSellPrice,
  });

  @override
  List<Object?> get props => [defaultPurchasePrice, defaultSellPrice];
}

/// Updates a dynamic API parameter (e.g., 'item_type' -> 'MINIFIG').
class CatalogItemFormApiParameterChanged extends CatalogItemFormEvent {
  final String key;
  final String value;

  const CatalogItemFormApiParameterChanged(this.key, this.value);

  @override
  List<Object?> get props => [key, value];
}

/// Submits the form to Create or Update the item via UseCases.
class CatalogItemFormSubmitted extends CatalogItemFormEvent {}

/// Triggers fetching item details (like Name, Photo, Tags) from the external API based on current API Link parameters.
class CatalogItemFormFetchDetailsRequested extends CatalogItemFormEvent {}
