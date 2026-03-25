import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewPage extends HookWidget {
  const WebviewPage({super.key, this.url, this.html});

  final String? url;
  final String? html;

  void loadContent(
    WebViewController webviewController,
  ) {
    if (url == null && html == null) {
      return;
    }
    if (url != null) {
      loadUrl(webviewController, url!);
    } else if (html != null) {
      loadHtml(webviewController, html!);
    }
  }

  void loadUrl(WebViewController webviewController, String url) {
    webviewController.loadRequest(Uri.parse(url));
  }

  void loadHtml(WebViewController webviewController, String html) {
    webviewController.loadHtmlString(html);
  }

  @override
  Widget build(BuildContext context) {
    final title = useState("");
    final webviewController = useMemoized(() => WebViewController());
    final loadProgress = useState(0);

    useEffect(() {
      webviewController
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.transparent)
        ..addJavaScriptChannel('appPostStatus', onMessageReceived: (message) {
          // 重置
        })
        ..enableZoom(false)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {
              loadProgress.value = progress;
            },
            onPageStarted: (String url) {},
            onPageFinished: (String url) async {
              if (url.startsWith('http')) {
                title.value = await webviewController.getTitle() ?? '';
              } else {
                title.value = url;
              }
            },
            onWebResourceError: (WebResourceError error) {},
            onNavigationRequest: (NavigationRequest request) {
              return NavigationDecision.navigate;
            },
          ),
        );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        loadContent(webviewController);
      });
      return null;
    }, []);

    return Scaffold(
        appBar: AppBar(
          title: Text(title.value),
        ),
        body: Column(
          children: [
            if (loadProgress.value > 0 && loadProgress.value < 100)
              LinearProgressIndicator(
                minHeight: 1,
                value: loadProgress.value / 100,
              ),
            Expanded(
              child: WebViewWidget(
                controller: webviewController,
              ),
            ),
          ],
        ));
  }
}
