import 'package:flutter/cupertino.dart';
import 'package:flutter_custom_photos_app/ui/photos/asset_grid_tab.dart';
import 'package:flutter_custom_photos_app/state/sync_layer.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.photo_on_rectangle),
            label: 'Photos',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.video_camera),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.heart_fill),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.viewfinder),
            label: 'Screenshots',
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        return CupertinoTabView(
          builder: (BuildContext context) {
            switch (index) {
              case 0:
                return AssetGridTab(
                  provider: photosProvider,
                  title: 'Photos',
                );
              case 1:
                return AssetGridTab(
                  provider: videosProvider,
                  title: 'Videos',
                );
              case 2:
                return AssetGridTab(
                  provider: favoritesProvider,
                  title: 'Favorites',
                );
              case 3:
                return AssetGridTab(
                  provider: screenshotsProvider,
                  title: 'Screenshots',
                );
              default:
                return AssetGridTab(
                  provider: photosProvider,
                  title: 'Photos',
                );
            }
          },
        );
      },
    );
  }
}
