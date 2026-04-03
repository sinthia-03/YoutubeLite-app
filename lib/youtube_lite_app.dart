import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtubelite/core/constans/app_String.dart';
import 'package:youtubelite/core/constans/app_colors.dart';
import 'package:youtubelite/presentation/screen/home_screen.dart';

class YouTubeLiteApp extends StatelessWidget {
  const YouTubeLiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: AppColors.youtubePrimary,
          surface: AppColors.surfaceDark,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        splashColor: AppColors.youtubePrimary.withValues(alpha: 0.12),
        highlightColor: AppColors.youtubePrimary.withValues(alpha: 0.06),
        useMaterial3: true,
      ),
      home: HomeScreen(),

    );
  }
}
