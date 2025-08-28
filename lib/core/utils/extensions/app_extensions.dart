import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:space_trade_test/core/providers/loading_overlay_provider.dart';

extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
}

extension BuildContextExtension on BuildContext {
  get screenWidth => MediaQuery.of(this).size.width;
  get screenHeight => MediaQuery.of(this).size.height;

  void dismissKeyboard() {
    if (MediaQuery.of(this).viewInsets.bottom != 0) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}

extension NavigationExtension on BuildContext {
  push(Widget widget) {
    'pushing to $widget'.log();
    return Navigator.of(
      this,
    ).push(MaterialPageRoute(builder: (context) => widget));
  }

  pushReplacement(Widget widget) => Navigator.of(
    this,
  ).pushReplacement(MaterialPageRoute(builder: (context) => widget));
  pop() => Navigator.of(this).pop();
}

extension LoadingOverlayEx on BuildContext {
  bool get isLoading => read<LoadingOverlayProvider>().isLoading;

  void showLoader({bool shouldRebuild = true}) {
    read<LoadingOverlayProvider>().show(shouldRebuild: shouldRebuild);
  }

  void hideLoader({bool shouldRebuild = true}) {
    read<LoadingOverlayProvider>().hide(shouldRebuild: shouldRebuild);
  }

  void setIsWhiteBg(bool value, {bool shouldRebuild = true}) {
    read<LoadingOverlayProvider>().setIsWhiteBg(
      value,
      shouldRebuild: shouldRebuild,
    );
  }
}

extension AppLogger on Object? {
  /// An extension that logs the [toString] method of an Object.
  void log() => dev.log(toString());
}
