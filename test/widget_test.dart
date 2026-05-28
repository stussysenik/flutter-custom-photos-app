import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_custom_photos_app/main.dart';
import 'package:flutter_custom_photos_app/state/sync_layer.dart';
import 'package:photo_manager/photo_manager.dart';

void main() {
  testWidgets('App Scaffold smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        photoPermissionProvider.overrideWith((ref) async => PermissionState.authorized),
        photosProvider.overrideWith((ref) async => <AssetEntity>[]),
        videosProvider.overrideWith((ref) async => <AssetEntity>[]),
        favoritesProvider.overrideWith((ref) async => <AssetEntity>[]),
        screenshotsProvider.overrideWith((ref) async => <AssetEntity>[]),
      ],
      child: const CustomPhotosApp(),
    ));

    // Pump to let the FutureProvider resolve its empty list
    await tester.pump();

    // Verify that our tabs exist
    expect(find.text('Photos'), findsWidgets);
    expect(find.text('Videos'), findsWidgets);
    expect(find.text('Favorites'), findsWidgets);
    expect(find.text('Screenshots'), findsWidgets);
  });
}
