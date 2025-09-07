import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

// void main() {
//   runApp(const MyApp());
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LiveLaw Top Stories',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const TopStoriesPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TopStoriesPage extends StatefulWidget {
  const TopStoriesPage({super.key});

  @override
  State<TopStoriesPage> createState() => _TopStoriesPageState();
}

class _TopStoriesPageState extends State<TopStoriesPage> {
  final RefreshController _refreshController = RefreshController();
  late final WebViewController _webViewController;

  bool isLoading = true;
  double progress = 0;

  @override
  void initState() {
    super.initState();

    // Initialize WebViewController
    _webViewController =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                setState(() {
                  this.progress = progress / 100;
                  isLoading = progress < 100;
                });
              },
              onPageStarted: (String url) {
                setState(() => isLoading = true);
              },
              onPageFinished: (String url) {
                setState(() => isLoading = false);
                _refreshController.refreshCompleted();
              },
              onWebResourceError: (WebResourceError error) {
                setState(() => isLoading = false);
                _refreshController.refreshFailed();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error loading page: ${error.description}'),
                  ),
                );
              },
            ),
          )
          ..loadRequest(Uri.parse('https://www.livelaw.in/top-stories'));
  }

  void _onRefresh() {
    _webViewController.reload();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LiveLaw Top Stories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed:
                () => _webViewController.loadRequest(
                  Uri.parse('https://www.livelaw.in/top-stories'),
                ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (isLoading)
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              color: Colors.blue,
            ),
          Expanded(
            child: SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              header: const WaterDropHeader(
                waterDropColor: Colors.blue,
                complete: Icon(Icons.check, color: Colors.blue),
                failed: Icon(Icons.error, color: Colors.red),
              ),
              child: WebViewWidget(controller: _webViewController),
            ),
          ),
        ],
      ),
    );
  }
}
