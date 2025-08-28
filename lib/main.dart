import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:space_trade_test/core/providers/loading_overlay_provider.dart';
import 'package:space_trade_test/core/providers/theme_notifier.dart';
import 'package:space_trade_test/core/theme/app_theme.dart';
import 'package:space_trade_test/core/utils/helpers/dismissable_keyboard_helper.dart';
import 'package:space_trade_test/core/widgets/loading_overlay.dart';
import 'package:space_trade_test/features/app/app_manager.dart';
import 'package:space_trade_test/features/app/app_provider.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/signup_email_mobile_screen.dart';

void main() async {
  await AppManager.initialize();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) {
        return AppProvider(child: const MyApp());
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LoadingOverlayProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return DismissableKeyboardFeature(
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppThemes.lightTheme,
              darkTheme: AppThemes.darkTheme,
              themeMode: themeProvider.themeMode,
              builder: (context, child) {
                return LoadingOverlay(child: child!);
              },
              home: SignupEmailMobileScreen(),
            ),
          );
        },
      ),
    );
  }
}
