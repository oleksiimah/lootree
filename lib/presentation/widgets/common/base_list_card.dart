import 'package:flutter/material.dart';

/// A highly reusable layout shell for list items.
/// It provides a consistent horizontal structure with slots for badges and trailing data.
class BaseListCard extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final bool isArchived;
  final VoidCallback? onTap;

  // Custom slots for domain-specific UI
  final Widget? subtitleArea;
  final Widget? trailingArea;
  final Widget? topLeftOverlay;

  const BaseListCard({
    super.key,
    required this.title,
    this.imageUrl,
    this.isArchived = false,
    this.onTap,
    this.subtitleArea,
    this.trailingArea,
    this.topLeftOverlay,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Section (fixed width)
              SizedBox(
                width: 80,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildImage(),
                    // Top Left Overlay slot
                    if (topLeftOverlay != null)
                      Positioned(top: 4, left: 4, child: topLeftOverlay!),
                  ],
                ),
              ),

              // Text Section (Takes remaining space)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // Archive Badge placed neatly beside the title
                          if (isArchived)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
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
                      ),
                      if (subtitleArea != null) ...[
                        const SizedBox(height: 4),
                        Flexible(child: subtitleArea!),
                      ],
                    ],
                  ),
                ),
              ),

              // Trailing Section (Far Right - Takes only needed space)
              if (trailingArea != null)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: trailingArea!,
                ),
            ],
          ),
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
        child: Icon(Icons.image_not_supported, color: Colors.grey, size: 24),
      ),
    );
  }
}
