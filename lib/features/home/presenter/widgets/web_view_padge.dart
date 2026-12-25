import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPadge extends StatefulWidget {
  final String url;
  const new({super.key, required this.url});

  @override
  State<WebViewPadge> createState() => _WebViewPadgeState();
}

class _WebViewPadgeState extends State<WebViewPadge> {
  late final WebViewController controller;
  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: WebViewWidget(controller: controller),
    );
  }
}
