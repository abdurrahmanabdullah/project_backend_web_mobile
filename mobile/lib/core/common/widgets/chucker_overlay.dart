import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/material.dart';

/// Dev only: a small button on top of every page that opens Chucker.
class ChuckerOverlay extends StatefulWidget {
  final Widget child;

  const ChuckerOverlay({super.key, required this.child});

  @override
  State<ChuckerOverlay> createState() => _ChuckerOverlayState();
}

class _ChuckerOverlayState extends State<ChuckerOverlay> {
  bool _isOpen = false;

  Future<void> _open() async {
    final navigator = ChuckerFlutter.navigatorKey.currentState;
    if (navigator == null) return;

    ChuckerFlutter.showChuckerScreen();
    // The page just opened is on top. Hide the button until it closes.
    late Route<dynamic> page;
    navigator.popUntil((route) {
      page = route;
      return true;
    });
    setState(() => _isOpen = true);
    await page.popped;
    if (mounted) setState(() => _isOpen = false);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (!_isOpen)
          Positioned(
            left: 8,
            bottom: 80,
            child: SafeArea(
              child: Material(
                color: Colors.deepPurple,
                elevation: 4,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: _open,
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Icon(
                      Icons.wifi_find,
                      color: Colors.white,
                      size: 22,
                      semanticLabel: 'Open Chucker',
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
