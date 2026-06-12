import 'package:flutter/material.dart';

/// A reusable header card for item details across Catalog, Inventory, and Collection.
/// Displays the main image, title, item code, tags, prices, and archive status.
class ItemDetailHeaderCard extends StatelessWidget {
  final String title;
  final String? itemCode;
  final String? imageUrl;
  final List<String> tags;
  final int? newPrice;
  final int? usedPrice;
  final bool isArchived;

  /// Slot for generic action buttons below the details (e.g., links to other domains)
  final Widget? bottomActions;

  const ItemDetailHeaderCard({
    super.key,
    required this.title,
    this.itemCode,
    this.imageUrl,
    this.tags = const [],
    this.newPrice,
    this.usedPrice,
    this.isArchived = false,
    this.bottomActions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left: Square Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 120,
                    height: 120,
                    child: _buildImage(),
                  ),
                ),
                const SizedBox(width: 16),

                // Right: Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (itemCode != null && itemCode!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          itemCode!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey.shade600),
                        ),
                      ],
                      if (isArchived) ...[
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Archived',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.red.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                      if (tags.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children: tags.map((tag) => _buildTag(tag)).toList(),
                        ),
                      ],
                      const SizedBox(height: 12),
                      if (newPrice != null)
                        Text(
                          'Avg. New: $newPrice',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      if (usedPrice != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Avg. Used: $usedPrice',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),

            // Bottom slot for action buttons
            if (bottomActions != null) ...[
              const SizedBox(height: 16),
              bottomActions!,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }
    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(Icons.image_not_supported, color: Colors.grey, size: 32),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, color: Colors.black87),
      ),
    );
  }
}
