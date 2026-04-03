import 'package:flutter/material.dart';
import 'package:youtubelite/core/constans/app_String.dart';
import 'package:youtubelite/core/constans/app_colors.dart';
import 'package:youtubelite/presentation/screen/home/widget/youtube_nav_tile.dart';
import 'package:youtubelite/presentation/youtube/youtube_screen.dart';
import '../../core/constans/youtube_urls.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _opeUrls(String title, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YoutubeScreen(title: title, url: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            Container(
              width: 38,
              height: 25,
              decoration: BoxDecoration(
                color: AppColors.youtubePrimary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.play_arrow, color: Colors.white),
            ),
            Text(
              AppStrings.appName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),

      body: ListView(
        children: [
          _buildSectionHeader(AppStrings.sectionBrowse),
          YoutubeNavTile(
            icon: Icons.home,
            label: AppStrings.navHome,
            onTap: () => _opeUrls(AppStrings.navHome, YoutubeUrls.home),
          ),
          YoutubeNavTile(
            icon: Icons.subdirectory_arrow_left,
            label: AppStrings.navShorts,
            onTap: () => _opeUrls(AppStrings.navShorts, YoutubeUrls.shorts),
          ),
          YoutubeNavTile(
            icon: Icons.subscriptions,
            label: AppStrings.navSubscriptions,
            onTap: () => _opeUrls(
              AppStrings.navSubscriptions,
              YoutubeUrls.subscriptions,
            ),
          ),
          YoutubeNavTile(
            icon: Icons.explore,
            label: AppStrings.navExplore,
            onTap: () => _opeUrls(AppStrings.navExplore, YoutubeUrls.explore),
          ),
          YoutubeNavTile(
            icon: Icons.trending_up_sharp,
            label: AppStrings.navTrending,
            onTap: () => _opeUrls(AppStrings.navTrending, YoutubeUrls.trending),
          ),
          Divider(
            color: AppColors.divider,
            height: 1,
            indent: 6,
            endIndent: 16,
          ),

          _buildSectionHeader(AppStrings.sectionLibrary),
          YoutubeNavTile(
            icon: Icons.history_rounded,
            label: AppStrings.navHistory,
            onTap: () => _opeUrls(AppStrings.navHistory, YoutubeUrls.history),
          ),
          YoutubeNavTile(
            icon: Icons.watch_later_outlined,
            label: AppStrings.navWatchLater,
            onTap: () =>
                _opeUrls(AppStrings.navWatchLater, YoutubeUrls.watchLater),
          ),
          YoutubeNavTile(
            icon: Icons.thumb_up_alt_outlined,
            label: AppStrings.navLikedVideos,
            onTap: () =>
                _opeUrls(AppStrings.navLikedVideos, YoutubeUrls.likedVideos),
          ),
          Divider(
            color: AppColors.divider,
            height: 1,
            indent: 16,
            endIndent: 16,
          ),
          _buildSectionHeader(AppStrings.sectionMore),
          YoutubeNavTile(
            icon: Icons.settings_outlined,
            label: AppStrings.navSettings,
            onTap: () => _opeUrls(AppStrings.navSettings, YoutubeUrls.settings),
          ),
          YoutubeNavTile(
            icon: Icons.help_outline_rounded,
            label: AppStrings.navHelp,
            onTap: () => _opeUrls(AppStrings.navHelp, YoutubeUrls.help),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, top: 15, bottom: 15),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textHint,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
