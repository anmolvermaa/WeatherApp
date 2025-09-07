import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TabLayout extends StatelessWidget {
  const TabLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          children: [
            Container(color: Colors.blueAccent),
            Container(color: Colors.yellow),
            Container(color: Colors.blueGrey),
          ],
        ),

        bottomNavigationBar: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.face), text: "Profile"),
              Tab(icon: Icon(Icons.settings), text: "settings"),
            ],
          ),
        ),
      ),
    );
  }
}

class ExpandContainer extends StatelessWidget {
  const ExpandContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Title")),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(height: 100, color: Colors.blueAccent),
          ),
          Expanded(
            flex: 1,
            child: Container(
              height: 100,
              color: const Color.fromARGB(255, 19, 86, 201),
            ),
          ),
          Expanded(child: Container(height: 100, color: Colors.blueAccent)),
        ],
      ),
    );
  }
}

// webView -> not loading the images from the url.
class web_View extends StatefulWidget {
  const web_View({super.key});
  @override
  State<web_View> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<web_View> {
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller =
        WebViewController()
          ..loadRequest(Uri.parse("https://www.livelaw.in/top-stories"));
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: controller);
  }
}
