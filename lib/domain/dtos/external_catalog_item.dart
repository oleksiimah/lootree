class ExternalCatalogItem {
  final String apiQuery;
  final String name;
  final String? itemCode;
  final String? photoUrl;
  final int? newPrice;
  final int? usedPrice;

  // A list of apiQueries representing the items this item consists of (children).
  final List<String> consistsOfQueries;

  // A list of apiQueries representing the items this item is part of (parents).
  final List<String> partOfQueries;

  const ExternalCatalogItem({
    required this.apiQuery,
    required this.name,
    this.itemCode,
    this.photoUrl,
    this.newPrice,
    this.usedPrice,
    this.consistsOfQueries = const [],
    this.partOfQueries = const [],
  });
}
