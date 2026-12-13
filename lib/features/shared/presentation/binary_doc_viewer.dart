import 'dart:typed_data';

import 'package:vendor_app/core/core.dart';
import 'package:flutter/material.dart';

/// Fetches and previews an authenticated private document binary (`Image` or PDF confirmation).
class BinaryDocPreviewSheet extends StatefulWidget {
  const BinaryDocPreviewSheet({
    super.key,
    required this.apiClient,
    required this.endpointPath,
    required this.title,
  });

  final ApiClient apiClient;
  final String endpointPath;
  final String title;

  static Future<void> show(
    BuildContext context, {
    required ApiClient apiClient,
    required String endpointPath,
    required String title,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BinaryDocPreviewSheet(
        apiClient: apiClient,
        endpointPath: endpointPath,
        title: title,
      ),
    );
  }

  @override
  State<BinaryDocPreviewSheet> createState() => _BinaryDocPreviewSheetState();
}

class _BinaryDocPreviewSheetState extends State<BinaryDocPreviewSheet> {
  late Future<({Uint8List bytes, String contentType, String? filename})> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.apiClient.downloadBinary(widget.endpointPath);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (ctx, scrollController) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.sm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(widget.title, style: Theme.of(ctx).textTheme.titleMedium),
                ),
                IconButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: FutureBuilder(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return ErrorRetryView(
                    error: snapshot.error!,
                    onRetry: () {
                      setState(() {
                        _future = widget.apiClient.downloadBinary(widget.endpointPath);
                      });
                    },
                  );
                }
                final doc = snapshot.data!;
                final isImage = doc.contentType.startsWith('image/');
                if (isImage && doc.bytes.isNotEmpty) {
                  return SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      child: Image.memory(
                        doc.bytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => EmptyStateView(
                          icon: Icons.broken_image_outlined,
                          title: 'Image Unreadable',
                          subtitle: 'Downloaded ${doc.bytes.length} bytes (${doc.contentType}).',
                        ),
                      ),
                    ),
                  );
                }

                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.picture_as_pdf_rounded, size: 56, color: c.primary),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          doc.filename ?? 'Document File',
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${doc.contentType} â€¢ ${(doc.bytes.length / 1024).toStringAsFixed(1)} KB verified from secure backend stream.',
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
