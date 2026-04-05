import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class WebviewPage extends HookWidget {
  const WebviewPage({super.key, this.url, this.html});

  final String? url;
  final String? html;

  void loadContent(InAppWebViewController webviewController) {
    if (url == null && html == null) {
      return;
    }
    if (url != null) {
      loadUrl(webviewController, url!);
    } else if (html != null) {
      loadHtml(webviewController, html!);
    }
  }

  void loadUrl(InAppWebViewController webviewController, String url) {
    webviewController.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
  }

  void loadHtml(InAppWebViewController webviewController, String html) {
    webviewController.loadData(data: html);
  }

  Future<bool> _onWillPop(InAppWebViewController? controller) async {
    if (controller != null && await controller.canGoBack()) {
      controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final title = useState("");
    final loadProgress = useState(0);
    final webviewController = useState<InAppWebViewController?>(null);
    final webviewKey = useMemoized(() => GlobalKey());

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _onWillPop(webviewController.value);
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () async {
              final shouldPop = await _onWillPop(webviewController.value);
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
          title: Text(title.value),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        body: Column(
          children: [
            if (loadProgress.value > 0 && loadProgress.value < 100)
              LinearProgressIndicator(
                minHeight: 1,
                value: loadProgress.value / 100,
              ),
            Expanded(
              child: InAppWebView(
                key: webviewKey,
                initialSettings: InAppWebViewSettings(
                  javaScriptEnabled: true,
                  transparentBackground: true,
                  supportZoom: true,
                ),
                onWebViewCreated: (controller) {
                  webviewController.value = controller;
                  controller.addJavaScriptHandler(
                    handlerName: 'appPostStatus',
                    callback: (arguments) {
                      // 预留 JS 回调处理
                      return null;
                    },
                  );
                  loadContent(controller);
                },
                onProgressChanged: (controller, progress) {
                  loadProgress.value = progress;
                },
                onLoadStart: (controller, url) {},
                onLoadStop: (controller, url) async {
                  final currentUrl = url?.toString() ?? '';
                  if (currentUrl.startsWith('http')) {
                    title.value = await controller.getTitle() ?? '';
                  } else {
                    title.value = currentUrl;
                  }
                },
                onReceivedError: (controller, request, error) {},
                shouldOverrideUrlLoading: (controller, action) async {
                  return NavigationActionPolicy.ALLOW;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
