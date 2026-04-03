import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:youtubelite/core/constans/app_colors.dart';
import 'package:youtubelite/presentation/screen/home/widget/full_screen_loading_overlay.dart';

class WebViewRapper extends StatefulWidget {
  const WebViewRapper({super.key, required this.urls, required this.title});

  final String urls;
  final String title;

  @override
  State<WebViewRapper> createState() => _WebViewRapperState();
}

class _WebViewRapperState extends State<WebViewRapper> {
  late final WebViewController _controller;
  final ValueNotifier<bool> _isLoading = ValueNotifier(true);

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => _isLoading.value = true,
          onPageFinished: (_) {
            _isLoading.value = false;
            _controller.runJavaScript('''
              var navBar = document.querySelector('ytm-pivot-bar-renderer');
              if (navBar) navBar.style.display = 'none';
            ''');
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.urls));
  }

  @override
  void dispose() {
    _isLoading.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isLoading,
      builder: (context, value, child) {
        return FullScreenLoadingOverlay(
          isLoading: value,
          loadingWidget: CircularProgressIndicator(
            color: AppColors.youtubePrimary,
          ),
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.backgroundDark,
              title: Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: WebViewWidget(controller: _controller),
          ),
        );
      },
    );
  }
}
