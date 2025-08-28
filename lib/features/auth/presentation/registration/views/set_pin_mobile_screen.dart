import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/core/widgets/num_pad_button.dart';
import 'package:space_trade_test/core/widgets/pinput_reusable_widget.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/confirm_pin_mobile_screen.dart';

class SetPinMobileScreen extends StatefulWidget {
  const SetPinMobileScreen({super.key});

  @override
  State<SetPinMobileScreen> createState() => _SetPinMobileScreenState();
}

class _SetPinMobileScreenState extends State<SetPinMobileScreen> {
  final TextEditingController _pinController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final FocusNode _pinFocusNode = FocusNode();

  bool _hasNavigated = false;
  final int pinLength = 4;

  @override
  void initState() {
    super.initState();
    _pinFocusNode.requestFocus();
    _pinController.addListener(() {
      if (_pinController.text.length == pinLength && !_hasNavigated) {
        _hasNavigated = true;
        _onPinComplete();
      }
    });
  }

  @override
  void dispose() {
    _pinController.dispose();
    _pinFocusNode.dispose();
    super.dispose();
  }

  void _onPinComplete() {
    if (_pinController.text.length == pinLength) {
      _pinFocusNode.unfocus();
      // Navigate to confirm pin screen
      context.push(
        ConfirmPinMobileScreen(originalPin: _pinController.text),
      );
    }
  }

  PinTheme defaultPinTheme(BuildContext context) => PinTheme(
    height: 50,
    width: 50,
    textStyle: context.textTheme.headlineMedium!.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      color: context.colorScheme.surface,
      border: Border.all(color: context.colorScheme.outlineVariant),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            SpaceTradeHeaderMobile(
              title: 'Set Pin',
              subtitle:
                  'Create a secure 4-digit PIN for logging in & authorizing transactions',
              showBackButton: Navigator.of(context).canPop(),
            ),
            VerticalSpacing(40),

            // Pin Input
            PinputReusableWidget(
              defaultPinTheme: defaultPinTheme(context),
              focusNode: _pinFocusNode,
              readOnly: true,
              obscureText: true,
              length: pinLength,
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    width: 2,
                    height: 22,
                    color: context.colorScheme.primary,
                  ),
                ],
              ),
              validator: (value) {
                if (value.toString().length < pinLength) {
                  return 'PIN must be $pinLength digits';
                }
                return null;
              },
              controller: _pinController,
              onCompleted: (pin) => _onPinComplete(),
            ),

            VerticalSpacing(context.screenHeight * 0.15),

            // Custom Numpad
            NumPadWidget(controller: _pinController, otpLength: pinLength),
            VerticalSpacing(24),
            Text(
              'I will do this later! Remind me',
              style: context.textTheme.labelLarge!.copyWith(
                color: context.colorScheme.primary,
              ),
            ),
            VerticalSpacing(10),
          ],
        ),
      ),
    );
  }
}
