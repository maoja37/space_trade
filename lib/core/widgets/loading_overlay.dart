import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:space_trade_test/core/providers/loading_overlay_provider.dart';
import 'package:space_trade_test/core/widgets/app_circular_loader.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    this.child,
    this.overlayColor = const Color(0x06031466),
  });
  final Widget? child;

  final Color overlayColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child ?? const SizedBox(),
        Consumer<LoadingOverlayProvider>(
          builder: (context, value, child) {
            return Visibility(
              visible: value.isLoading,
              child: Container(
                height: double.infinity,
                width: double.infinity,
                color: Colors.black87.withValues(alpha: 0.1),
                alignment: Alignment.center,
                child: const AppCircularLoader(size: Size(150, 150)),
              ),
            );
          },
        ),
      ],
    );
  }
}