class ExternalCatalogItem {
  final String apiQuery;
  final String name;
  final String? itemCode;
  final String? photoUrl;
  final int? newPrice;
  final int? usedPrice;

  /// A map where the key is the child's apiQuery and the value is the quantity
  /// required for this specific composition.
  final Map<String, int> consistsOfQueries;

  // A list of apiQueries representing the items this item is part of (parents).
  final List<String> partOfQueries;

  const ExternalCatalogItem({
    required this.apiQuery,
    required this.name,
    this.itemCode,
    this.photoUrl,
    this.newPrice,
    this.usedPrice,
    this.consistsOfQueries = const {},
    this.partOfQueries = const [],
  });
}
