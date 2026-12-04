import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

const String kUrl = 'https://windows.tailcddd89.ts.net:8095/?k=338599';

void main() {
  runApp(const WeChatRemoteApp());
}

class WeChatRemoteApp extends StatelessWidget {
  const WeChatRemoteApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '微信遠程',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final WebViewController _c;

  @override
  void initState() {
    super.initState();
    final params = WebKitWebViewControllerCreationParams(
      allowsInlineMediaPlayback: true,
      mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
    );
    _c = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF111111))
      ..loadRequest(Uri.parse(kUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('微信遠程'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _c.loadRequest(Uri.parse(kUrl)),
          ),
        ],
      ),
      body: SafeArea(child: WebViewWidget(controller: _c)),
    );
  }
}
