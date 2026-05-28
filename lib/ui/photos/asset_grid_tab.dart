import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class AssetGridTab extends ConsumerWidget {
  final FutureProvider<List<AssetEntity>> provider;
  final String title;

  const AssetGridTab({
    super.key,
    required this.provider,
    required this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAssets = ref.watch(provider);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(title),
      ),
      child: SafeArea(
        child: asyncAssets.when(
          data: (assets) {
            if (assets.isEmpty) {
              return const Center(child: Text('No media found.'));
            }
            return GridView.builder(
              padding: const EdgeInsets.all(2),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: assets.length,
              itemBuilder: (context, index) {
                final asset = assets[index];
                return _AssetItem(asset: asset);
              },
            );
          },
          loading: () => const Center(child: CupertinoActivityIndicator()),
          error: (err, stack) => Center(
            child: Text('Error: $err', textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}

class _AssetItem extends StatelessWidget {
  final AssetEntity asset;

  const _AssetItem({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AssetEntityImage(
          asset,
          isOriginal: false,
          thumbnailSize: const ThumbnailSize.square(200),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const Center(child: Icon(CupertinoIcons.exclamationmark_triangle)),
        ),
        if (asset.type == AssetType.video)
          const Positioned(
            bottom: 4,
            right: 4,
            child: Icon(
              CupertinoIcons.video_camera_solid,
              color: CupertinoColors.white,
              size: 16,
            ),
          ),
        if (asset.isFavorite)
          const Positioned(
            top: 4,
            right: 4,
            child: Icon(
              CupertinoIcons.heart_fill,
              color: CupertinoColors.systemRed,
              size: 16,
            ),
          ),
      ],
    );
  }
}
