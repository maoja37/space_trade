import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';

class NumPadWidget extends StatefulWidget {
  final TextEditingController controller;
  final int otpLength;
  const NumPadWidget({
    super.key,
    required this.controller,
    required this.otpLength,
  });

  @override
  State<NumPadWidget> createState() => _NumPadWidgetState();
}

class _NumPadWidgetState extends State<NumPadWidget> {
  void _onNumberPressed(String number) {
    if (widget.controller.length < widget.otpLength) {
      setState(() {
        widget.controller.text += number;
      });
    }
  }

  void _onBackspacePressed() {
    if (widget.controller.text.isNotEmpty) {
      setState(() {
        widget.controller.text = widget.controller.text.substring(
          0,
          widget.controller.length - 1,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1.5,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          switch (index) {
            case 9:
              return const SizedBox.shrink();
            case 10:
              return _NumpadButton(
                number: '0',
                onPressed: () => _onNumberPressed('0'),
              );
            case 11:
              return _NumpadButton(
                onPressed: _onBackspacePressed,
                icon: const Icon(Icons.backspace, color: Colors.red),
              );
            default:
              // Numbers 1-9
              return _NumpadButton(
                number: (index + 1).toString(),
                onPressed: () => _onNumberPressed((index + 1).toString()),
              );
          }
        },
      ),
    );
  }
}

class _NumpadButton extends StatelessWidget {
  final String? number;
  final Widget? icon;
  final VoidCallback onPressed;

  const _NumpadButton({this.number, required this.onPressed, this.icon})
    : assert(
        number != null || icon != null,
        'Either number or icon must be provided',
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colorScheme.surface,
          border: Border.all(color: context.colorScheme.outlineVariant),
        ),
        child: Center(
          child:
              icon ??
              Text(
                number!,
                style: context.textTheme.headlineMedium!.copyWith(fontSize: 16),
              ),
        ),
      ),
    );
  }
}
