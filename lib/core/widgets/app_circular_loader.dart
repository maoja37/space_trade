import 'package:flutter/material.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';

class AppCircularLoader extends StatelessWidget {
  const AppCircularLoader({super.key, this.size = const Size(20, 20)});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height,
      width: size.width,
      child: CircularProgressIndicator(
        strokeWidth: 12,
        valueColor: AlwaysStoppedAnimation<Color>(
          context.colorScheme.secondary.withOpacity(0.8),
        ),
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
