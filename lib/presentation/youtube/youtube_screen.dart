import 'package:flutter/material.dart';
import 'package:youtubelite/presentation/screen/home/widget/web_view_rapper.dart';

class YoutubeScreen extends StatefulWidget {
  const YoutubeScreen({
    super.key,
    required this.title,
    required this.url,
  });

  final String title;
  final String url;

  @override
  State<YoutubeScreen> createState() => _YoutubeScreenState();
}

class _YoutubeScreenState extends State<YoutubeScreen> {
  @override
  Widget build(BuildContext context) {
    return WebViewRapper(
      urls: widget.url,
      title: widget.title,
    );
  }
}