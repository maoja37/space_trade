import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';

class PinputReusableWidget extends StatefulWidget {
  const PinputReusableWidget({
    required this.defaultPinTheme,
    required this.length,
    required this.cursor,
    super.key,
    this.onChanged,
    this.onCompleted,
    this.controller,
    this.obscureText = true,
    this.focusNode,
    this.validator,
    this.readOnly = false,
  });

  final PinTheme defaultPinTheme;
  final int length;
  final Widget cursor;
  final void Function(String)? onChanged;
  final void Function(String)? onCompleted;
  final TextEditingController? controller;
  final bool obscureText;
  final FocusNode? focusNode;
  final bool? readOnly;
  final String? Function(String?)? validator;

  @override
  State<PinputReusableWidget> createState() => _PinputReusableWidgetState();
}

class _PinputReusableWidgetState extends State<PinputReusableWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Pinput(
      pinAnimationType: PinAnimationType.fade,
      focusNode: widget.focusNode,
      obscureText: widget.obscureText,
      readOnly: widget.readOnly!,
      obscuringWidget: Text(
        '●',
        style: TextStyle(
          fontSize: 20,
          color: context.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      defaultPinTheme: widget.defaultPinTheme,
      length: widget.length,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      cursor: widget.cursor,
      onChanged: widget.onChanged,
      onCompleted: widget.onCompleted,
      controller: widget.controller,
      validator: widget.validator,
      errorTextStyle: TextStyle(
        height: 1.9,
        color: context.colorScheme.error,
        fontSize: 14,
      ),
    );
  }
}
