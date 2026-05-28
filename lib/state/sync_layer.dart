import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';

final photoPermissionProvider = FutureProvider<PermissionState>((ref) async {
  final PermissionState ps = await PhotoManager.requestPermissionExtend();
  return ps;
});

final _albumsProvider = FutureProvider<List<AssetPathEntity>>((ref) async {
  final permission = await ref.watch(photoPermissionProvider.future);
  if (!permission.isAuth) {
    throw Exception('Permission not granted');
  }
  return PhotoManager.getAssetPathList(
    type: RequestType.common, // Covers image and video
  );
});

final photosProvider = FutureProvider<List<AssetEntity>>((ref) async {
  final permission = await ref.watch(photoPermissionProvider.future);
  if (!permission.isAuth) throw Exception('Permission not granted');

  // getAssetPathList with type image
  final albums = await PhotoManager.getAssetPathList(type: RequestType.image, onlyAll: true);
  if (albums.isEmpty) return [];

  final recentAlbum = albums.first;
  final assetCount = await recentAlbum.assetCountAsync;
  return recentAlbum.getAssetListRange(start: 0, end: assetCount);
});

final videosProvider = FutureProvider<List<AssetEntity>>((ref) async {
  final permission = await ref.watch(photoPermissionProvider.future);
  if (!permission.isAuth) throw Exception('Permission not granted');

  // getAssetPathList with type video
  final albums = await PhotoManager.getAssetPathList(type: RequestType.video, onlyAll: true);
  if (albums.isEmpty) return [];

  final recentAlbum = albums.first;
  final assetCount = await recentAlbum.assetCountAsync;
  return recentAlbum.getAssetListRange(start: 0, end: assetCount);
});

final favoritesProvider = FutureProvider<List<AssetEntity>>((ref) async {
  final albums = await ref.watch(_albumsProvider.future);
  // On iOS, there is usually a smart album named 'Favorites' or isAll can have a filter,
  // but it's more robust to look for an album with isAll == false and name 'Favorites'
  // Or we can query all and filter `isFavorite` (slower), but iOS provides a smart album.
  try {
    final favoritesAlbum = albums.firstWhere((album) => album.isAll == false && album.name == 'Favorites');
    final count = await favoritesAlbum.assetCountAsync;
    return favoritesAlbum.getAssetListRange(start: 0, end: count);
  } catch (e) {
    return [];
  }
});

final screenshotsProvider = FutureProvider<List<AssetEntity>>((ref) async {
  final albums = await ref.watch(_albumsProvider.future);
  try {
    final screenshotsAlbum = albums.firstWhere((album) => album.isAll == false && album.name == 'Screenshots');
    final count = await screenshotsAlbum.assetCountAsync;
    return screenshotsAlbum.getAssetListRange(start: 0, end: count);
  } catch (e) {
    return [];
  }
});
