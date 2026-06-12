import 'package:flutter/material.dart';

/// A highly reusable layout shell for grid items.
/// It handles the visual structure (card, image, title) and provides
/// generic slots for domain-specific widgets (tags, progress bars, badges).
class BaseGridCard extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final bool isArchived;
  final VoidCallback? onTap;

  // Custom slots for domain-specific UI
  final Widget? subtitleArea;
  final Widget? topLeftOverlay;
  final Widget? bottomImageOverlay;

  const BaseGridCard({
    super.key,
    required this.title,
    this.imageUrl,
    this.isArchived = false,
    this.onTap,
    this.subtitleArea,
    this.topLeftOverlay,
    this.bottomImageOverlay,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Section (forced to be exactly 1:1 square)
            AspectRatio(
              aspectRatio: 1.0,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildImage(),

                  // Top Left Overlay slot
                  if (topLeftOverlay != null)
                    Positioned(top: 4, left: 4, child: topLeftOverlay!),

                  // Top Right Overlay for Archived Status
                  if (isArchived)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade100.withOpacity(0.9),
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
                    ),

                  // Bottom Overlay slot
                  if (bottomImageOverlay != null)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: bottomImageOverlay!,
                    ),
                ],
              ),
            ),

            // Text Section (Takes remaining space, flexes for tags)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitleArea != null) ...[
                      const SizedBox(height: 4),
                      Expanded(child: subtitleArea!),
                    ],
                  ],
                ),
              ),
            ),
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
}
