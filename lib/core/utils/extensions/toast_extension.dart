// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:space_trade_test/core/theme/app_colors.dart';

enum ToastType { success, error, warning }

enum ToastPosition { top, center, bottom }

class ToastConfig {
  final Color backgroundColor;
  final Color borderColor;
  final Color titleColor;
  final Color subtitleColor;
  final IconData icon;

  const ToastConfig({
    required this.backgroundColor,
    required this.borderColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.icon,
  });
}

class CustomToast {
  static Map<ToastType, ToastConfig> _getToastConfigs(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return {
      ToastType.success: ToastConfig(
        backgroundColor: colorScheme.surfaceContainerHighest,
        borderColor: isDark ? AppColors.success : AppColors.success,
        titleColor: colorScheme.onSurfaceVariant,
        subtitleColor: colorScheme.onSurfaceVariant,
        icon: Icons.check_circle_rounded,
      ),
      ToastType.error: ToastConfig(
        backgroundColor: isDark ? AppColors.dark200 : AppColors.bg50,
        borderColor: AppColors.error,
        titleColor: AppColors.error,
        subtitleColor: isDark ? AppColors.grey100 : AppColors.grey700,
        icon: Icons.cancel_rounded,
      ),
      ToastType.warning: ToastConfig(
        backgroundColor: isDark ? AppColors.dark200 : AppColors.bg50,
        borderColor: AppColors.warning,
        titleColor: AppColors.warning,
        subtitleColor: isDark ? AppColors.grey100 : AppColors.grey700,
        icon: Icons.warning_rounded,
      ),
    };
  }

  static Widget _buildToastContent({
    required BuildContext context,
    required String title,
    required String subtitle,
    required ToastType type,
    required VoidCallback onClose,
    required int duration,
  }) {
    final configs = _getToastConfigs(context);
    final config = configs[type]!;
    final theme = Theme.of(context);

    return _AnimatedToastContainer(
      config: config,
      theme: theme,
      duration: duration,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: config.borderColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(config.icon, color: config.borderColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: config.titleColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: config.subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onClose,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: config.titleColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(Icons.close, color: config.titleColor, size: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedToastContainer extends StatefulWidget {
  final ToastConfig config;
  final ThemeData theme;
  final int duration;
  final Widget child;

  const _AnimatedToastContainer({
    required this.config,
    required this.theme,
    required this.duration,
    required this.child,
  });

  @override
  State<_AnimatedToastContainer> createState() =>
      _AnimatedToastContainerState();
}

class _AnimatedToastContainerState extends State<_AnimatedToastContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: widget.duration),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: widget.config.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: widget.theme.colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(padding: const EdgeInsets.all(16), child: widget.child),
          // Progress bar at the bottom
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Container(
                height: 3,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: LinearProgressIndicator(
                  value: _animation.value,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    widget.config.borderColor,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

extension ToastExtension on BuildContext {
  void showCustomToast({
    required String title,
    required String subtitle,
    ToastType type = ToastType.success,
    ToastPosition position = ToastPosition.top,
    int toastDurationInSeconds = 3,
  }) {
    final FToast fToast = FToast();
    fToast.init(this);

    final screenHeight = MediaQuery.of(this).size.height;

    fToast.showToast(
      child: CustomToast._buildToastContent(
        context: this,
        title: title,
        subtitle: subtitle,
        type: type,
        duration: toastDurationInSeconds,
        onClose: () => fToast.removeCustomToast(),
      ),
      positionedToastBuilder: (context, child, gravity) {
        switch (position) {
          case ToastPosition.top:
            return Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 0,
              right: 0,
              child: child,
            );
          case ToastPosition.center:
            return Positioned(
              top: screenHeight * 0.5 - 50,
              left: 0,
              right: 0,
              child: child,
            );
          case ToastPosition.bottom:
            return Positioned(
              bottom: screenHeight * 0.1,
              left: 0,
              right: 0,
              child: child,
            );
        }
      },
      toastDuration: Duration(seconds: toastDurationInSeconds),
    );
  }
}
