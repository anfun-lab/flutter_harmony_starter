import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_harmony_starter/core/services/logger.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQrcodePage extends StatefulHookConsumerWidget {
  const ScanQrcodePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ScanQrcodePageState();
}

class _ScanQrcodePageState extends ConsumerState<ScanQrcodePage> {
  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(() => MobileScannerController());
    final isScanned = useState(false);
    final isTorchOn = useState(false);

    useEffect(() {
      return () => controller.dispose();
    }, []);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: const Text('扫描二维码', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        actions: [
          IconButton(
            icon: Icon(
              isTorchOn.value ? Icons.flash_on : Icons.flash_off,
              color: isTorchOn.value ? Colors.yellow : Colors.white,
            ),
            onPressed: () async {
              try {
                await controller.toggleTorch();
                isTorchOn.value = !isTorchOn.value;
              } catch (e) {
                logger.e('无法切换闪光灯: $e');
              }
            },
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 二维码扫描界面
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              if (!isScanned.value) {
                isScanned.value = true;
                final List<Barcode> barcodes = capture.barcodes;
                for (final barcode in barcodes) {
                  if (barcode.rawValue != null) {
                    context.pop(barcode.rawValue);
                    return;
                  }
                }
              }
            },
          ),

          // 扫描框覆盖层
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // 扫描提示文本
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Column(
              children: [
                const Text(
                  '将二维码放在扫描框内',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
