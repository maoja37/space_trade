import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/core/widgets/num_pad_button.dart';
import 'package:space_trade_test/core/widgets/pinput_reusable_widget.dart';

class ConfirmPinMobileScreen extends StatefulWidget {
  final String originalPin;

  const ConfirmPinMobileScreen({super.key, required this.originalPin});

  @override
  State<ConfirmPinMobileScreen> createState() => _ConfirmPinMobileScreenState();
}

class _ConfirmPinMobileScreenState extends State<ConfirmPinMobileScreen> {
  final TextEditingController _pinController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final FocusNode _pinFocusNode = FocusNode();

  bool _hasNavigated = false;
  bool _showError = false;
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
      // Reset error state when user starts typing again
      if (_showError && _pinController.text.isNotEmpty) {
        setState(() {
          _showError = false;
        });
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
    _pinFocusNode.unfocus();

    if (_pinController.text == widget.originalPin) {
      // PIN matches - proceed to next screen or complete setup
      _showSuccessAndProceed();
    } else {
      // PIN doesn't match - show error and reset
      setState(() {
        _showError = true;
        _hasNavigated = false;
      });

      // Clear the PIN after a short delay
      Future.delayed(Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _pinController.clear();
            _showError = false;
          });
          _pinFocusNode.requestFocus();
        }
      });
    }
  }

  void _showSuccessAndProceed() {
    // Show success message
    context.showCustomToast(title: 'Success', subtitle: 'PIN set successfully', type: ToastType.success);

    // Navigate to next screen (dashboard, login, etc.)
    // Replace this with your actual navigation logic
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (context) => Scaffold(
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 80),
                      VerticalSpacing(20),
                      Text(
                        'PIN Setup Complete!',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      VerticalSpacing(10),
                      Text('You can now use your PIN to access your account'),
                    ],
                  ),
                ),
              ),
        ),
      );
    });
  }

  PinTheme defaultPinTheme(BuildContext context) => PinTheme(
    height: 50,
    width: 50,
    textStyle: context.textTheme.headlineMedium!.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      color:
          _showError
              ? context.colorScheme.errorContainer
              : context.colorScheme.surface,
      border: Border.all(
        color:
            _showError
                ? context.colorScheme.error
                : context.colorScheme.outlineVariant,
      ),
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
              title: 'Confirm Pin',
              subtitle: 'Re-enter your PIN to confirm it',
              showBackButton: true,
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
                    color:
                        _showError
                            ? context.colorScheme.error
                            : context.colorScheme.primary,
                  ),
                ],
              ),
              validator: (value) {
                if (value.toString().length < pinLength) {
                  return 'PIN must be $pinLength digits';
                }
                if (value != widget.originalPin) {
                  return 'PINs do not match';
                }
                return null;
              },
              controller: _pinController,
              onCompleted: (pin) => _onPinComplete(),
            ),

            VerticalSpacing(16),

            // Error message
            AnimatedOpacity(
              opacity: _showError ? 1.0 : 0.0,
              duration: Duration(milliseconds: 200),
              child: Text(
                'PINs do not match. Please try again.',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            VerticalSpacing(context.screenHeight * 0.12),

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
