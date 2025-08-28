import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/features/auth/presentation/login/login_mobile_screen.dart';

class GoToLoginText extends StatelessWidget {
  const GoToLoginText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'I have account! ',
            style: context.textTheme.labelLarge!.copyWith(
              color: context.colorScheme.outline,
            ),
          ),
          TextSpan(
            text: "Go to Login",
            style: context.textTheme.labelLarge!.copyWith(
              color: context.colorScheme.primary,
            ),
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    context.push(LoginMobileScreen());
                  },
          ),
        ],
      ),
    );
  }
}
