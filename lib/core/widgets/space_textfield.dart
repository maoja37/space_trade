import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:space_trade_test/core/theme/app_colors.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';

class SpaceTextField extends StatefulWidget {
  const SpaceTextField({
    super.key,
    this.prefixIcon,
    this.validate = true,
    this.customValidator,
    this.errorTextOnValidation = 'This field is required',
    this.hintText,
    this.suffixIcon,
    this.isPassword = false,
    this.controller,
    this.textInputAction,
    this.textInputType,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.readOnly = false,
    this.onTap,
    this.inputFormatter,
    this.maxLength,
  });

  final Widget? prefixIcon;
  final bool validate;
  final FormFieldValidator<String>? customValidator;
  final String errorTextOnValidation;
  final String? hintText;
  final Widget? suffixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onFieldSubmitted;
  final bool readOnly;
  final VoidCallback? onTap;
    final List<TextInputFormatter>? inputFormatter;
  final int? maxLength;

  @override
  State<SpaceTextField> createState() => _SpaceTextFieldState();
}

class _SpaceTextFieldState extends State<SpaceTextField> {
  late final ValueNotifier<bool> _obscureText;
  late final StreamController<String?> _errorTextStreamController;
  @override
  void initState() {
    super.initState();
    _errorTextStreamController = StreamController<String?>.broadcast();
    _obscureText = ValueNotifier<bool>(true);
  }

  @override
  void dispose() {
    _obscureText.dispose();
    _errorTextStreamController.close();
    super.dispose();
  }

  Widget? _buildPrefixIcon() {
    if (widget.prefixIcon == null) return null;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: widget.prefixIcon,
    );
  }

  String? _val(String? value) {
    if (widget.customValidator != null) {
      final error = widget.customValidator!(value);
      if (error != null) {
        _errorTextStreamController.add(error);
        return error;
      }
    } else if (value == null || value.isEmpty) {
      _errorTextStreamController.add(widget.errorTextOnValidation);
      return value;
    }
    _errorTextStreamController.add(null);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ValueListenableBuilder<bool>(
          valueListenable: _obscureText,
          builder: (context, shouldObscureText, _) {
            return TextFormField(
              obscureText: widget.isPassword ? shouldObscureText : false,
              validator: widget.validate ? _val : null,
              readOnly: widget.readOnly,
              onTap: widget.onTap,
              controller: widget.controller,
              textInputAction: widget.textInputAction,
              keyboardType: widget.textInputType,
              onChanged: widget.onChanged,
              onEditingComplete: widget.onEditingComplete,
              onFieldSubmitted: widget.onFieldSubmitted,
              inputFormatters: [
                if (widget.maxLength != null)
                  LengthLimitingTextInputFormatter(widget.maxLength!),
                if (widget.inputFormatter != null) ...widget.inputFormatter!,
              ],
              decoration: InputDecoration(
                errorStyle: const TextStyle(height: 0, fontSize: 0),
                prefixIcon: _buildPrefixIcon(),
                hintText: widget.hintText,
                suffixIcon:
                    widget.isPassword
                        ? Padding(
                          padding: const EdgeInsets.all(10),
                          child: GestureDetector(
                            onTap:
                                () => _obscureText.value = !shouldObscureText,
                            child: Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: context.theme.cardColor,
                                border: Border.all(color: AppColors.grey100),
                                borderRadius: BorderRadius.circular(4),
                              ),

                              child: Text(shouldObscureText ? 'Show' : 'Hide'),
                            ),
                          ),
                        )
                        : Container(
                          margin: const EdgeInsets.only(right: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: widget.suffixIcon,
                          ),
                        ),
              ),
            );
          },
        ),
        StreamBuilder<String?>(
          stream: _errorTextStreamController.stream,
          builder: (context, snapshot) {
            if (snapshot.data != null && widget.validate) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FractionalTranslation(
                    translation: const Offset(0, 0.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        snapshot.data!,
                        style: TextStyle(color: Colors.red, fontSize: 11),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ),
                ],
              );
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }
}
