import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/space_button.dart';
import 'package:space_trade_test/core/widgets/space_scaffold.dart';
import 'package:space_trade_test/core/widgets/space_textfield.dart';
import 'package:space_trade_test/core/widgets/space_trade_header_mobile.dart';
import 'package:space_trade_test/features/auth/data/models/requests/reset_password_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/signup_complete_request.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/login/login_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/registration/cubit/sign_up_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/set_pin_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/signup_information_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/widgets/go_to_login_text.dart';

class CreatePasswordScreen extends StatefulWidget {
  final CreatePasswordDestination destination;
  final PreSignupParams preSignupParams;
  final FullSignUpParams fullSignUpParams;
  const CreatePasswordScreen({
    super.key,
    required this.destination,
    this.preSignupParams = const PreSignupParams.empty(),
    this.fullSignUpParams = const FullSignUpParams.empty(),
  });

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final List<bool> _passwordConditions = [false, false, false, false, false];
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.preSignupParams.email);
    passwordController.addListener(_validatePassword);
  }

  final List<String> _conditionTexts = [
    'At least 8 characters',
    '1 Capital Letter {A - Z}',
    'small letters {a - z}',
    'Number {0 - 9}',
    'Special character{e.g @ #}',
  ];

  Widget _buildConditionRow(String text, bool isMet) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color:
            isMet
                ? context.colorScheme.surfaceContainerHighest
                : context.colorScheme.surface,
        border: Border.all(color: context.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            color:
                isMet
                    ? context.colorScheme.onSurfaceVariant
                    : context.colorScheme.outline,
            size: 14,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: context.textTheme.labelSmall?.copyWith(
              color:
                  isMet
                      ? context.colorScheme.onSurfaceVariant
                      : context.colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }

  void _validatePassword() {
    String password = passwordController.text;
    setState(() {
      _passwordConditions[0] = password.length >= 8;
      _passwordConditions[1] = password.contains(RegExp(r'[A-Z]'));
      _passwordConditions[2] = password.contains(RegExp(r'[a-z]'));
      _passwordConditions[3] = password.contains(RegExp(r'[0-9]'));
      _passwordConditions[4] = password.contains(RegExp(r'[@$#%&!.]'));
    });
  }

  String? _passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  String? _confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  bool get _isFormValid {
    return _passwordConditions.every((condition) => condition) &&
        passwordController.text == confirmPasswordController.text &&
        emailController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty;
  }

  void _onButtonPress() {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        if (_formKey.currentState?.validate() ?? false) {
          if (_isFormValid) {
            context.read<SignUpCubit>().completeSignUp(
              SignUpCompleteRequest(
                authId: widget.preSignupParams.authId,
                email: widget.preSignupParams.email,
                otp: widget.preSignupParams.otp,
                firstName: widget.fullSignUpParams.firstName,
                lastName: widget.fullSignUpParams.lastName,
                phone: widget.fullSignUpParams.phoneNumber,
                username: widget.fullSignUpParams.username,
                password: passwordController.text,
              ),
            );
          } else {
            context.showCustomToast(
              title: 'Error occured',
              subtitle: 'Please ensure all password requirements are met',
              type: ToastType.error,
            );
          }
        }
        break;
      case CreatePasswordDestination.forgotPassword:
        if (_formKey.currentState?.validate() ?? false) {
          if (_isFormValid) {
            context.read<ForgotPasswordCubit>().resetPassword(
              ResetPasswordRequest(
                email: widget.preSignupParams.email,
                otp: widget.preSignupParams.otp,
                password: passwordController.text,
              ),
            );
          } else {
            context.showCustomToast(
              title: 'Error occured',
              subtitle: 'Please ensure all password requirements are met',
              type: ToastType.error,
            );
          }
        }

        break;
    }
  }

  String get _title {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        return 'Create Password';
      case CreatePasswordDestination.forgotPassword:
        return 'Create Your New Password';
    }
  }

  String get _subtitle {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        return 'Complete this form to Proceed';
      case CreatePasswordDestination.forgotPassword:
        return 'Enter a new password to finish resetting your account.';
    }
  }

  String get _buttonText {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        return 'Next';
      case CreatePasswordDestination.forgotPassword:
        return 'Update Password';
    }
  }

  String get _step {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        return '1';
      case CreatePasswordDestination.forgotPassword:
        return '2';
    }
  }

  String get _totalSteps {
    switch (widget.destination) {
      case CreatePasswordDestination.createAccount:
        return '3';
      case CreatePasswordDestination.forgotPassword:
        return '2';
    }
  }

  @override
  void dispose() {
    passwordController.removeListener(_validatePassword);
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Form(
        key: _formKey,
        child: MultiBlocListener(
          listeners: [
            BlocListener<SignUpCubit, SignUpState>(
              listener: (context, state) {
                state.maybeWhen(
                  orElse: () {
                    // context.hideLoader();
                  },
                  completeLoading: () {
                    context.showLoader();
                  },
                  completeError: (message) {
                    context.hideLoader();
                    context.showCustomToast(
                      title: 'Error Ocurred',
                      subtitle: message,
                      type: ToastType.error,
                    );
                    if (message == 'Incorrect otp') {
                      //This is temporary, it's because the otp is not working
                      context.pushReplacement(SetPinMobileScreen());
                    }
                  },
                  completeSuccess: (loginModel) {
                    context.hideLoader();
                    context.showCustomToast(
                      title: 'Success',
                      subtitle: 'Account created successfully',
                      type: ToastType.success,
                    );
                    context.pushReplacement(SetPinMobileScreen());
                  },
                );
              },
            ),
            BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                state.maybeWhen(
                  orElse: () {
                    context.hideLoader();
                  },
                  resetPasswordLoading: () => context.showLoader(),
                  resetPasswordError: (message) {
                    context.hideLoader();
                    context.showCustomToast(
                      title: 'Error Ocurred',
                      subtitle: message,
                      type: ToastType.error,
                    );
                    if (message == 'Token expired or not accepted ') {
                      //This is temporary, it's because the otp is not working
                      context.pushReplacement(LoginMobileScreen());
                    }
                  },
                  resetPasswordSuccess: (loginModel) {
                    context.hideLoader();
                    context.showCustomToast(
                      title: 'Success',
                      subtitle: 'Password reset successfully',
                      type: ToastType.success,
                    );
                    context.pushReplacement(LoginMobileScreen());
                  },
                );
              },
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpaceTradeHeaderMobile(
                step: _step,
                totalSteps: _totalSteps,
                showBackButton: Navigator.of(context).canPop(),
                title: _title,
                subtitle: _subtitle,
              ),
              VerticalSpacing(21),
              Padding(
                padding: EdgeInsets.only(left: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Email', style: context.textTheme.labelMedium),
                ),
              ),
              VerticalSpacing(8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: SpaceTextField(
                  controller: emailController,
                  hintText: 'E.g xxxx@mail.com',
                  customValidator: _emailValidator,
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: context.colorScheme.outline,
                  ),
                ),
              ),
              VerticalSpacing(20),
              Padding(
                padding: EdgeInsets.only(left: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Create password',
                    style: context.textTheme.labelMedium,
                  ),
                ),
              ),
              VerticalSpacing(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SpaceTextField(
                  controller: passwordController,
                  hintText: 'Type password here',
                  isPassword: true,
                  validate: true,
                  customValidator: _passwordValidator,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: context.colorScheme.outline,
                  ),
                ),
              ),

              if (passwordController.text.isNotEmpty) ...[
                VerticalSpacing(10),
                Padding(
                  padding: const EdgeInsets.only(left: 24),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      _conditionTexts.length,
                      (index) => _buildConditionRow(
                        _conditionTexts[index],
                        _passwordConditions[index],
                      ),
                    ),
                  ),
                ),
              ],
              VerticalSpacing(20),
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Text(
                  'Confirm password',
                  style: context.textTheme.labelMedium,
                ),
              ),
              VerticalSpacing(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SpaceTextField(
                  controller: confirmPasswordController,
                  hintText: 'Type password again',
                  isPassword: true,
                  validate: true,
                  customValidator: _confirmPasswordValidator,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: context.colorScheme.outline,
                  ),
                  textInputAction: TextInputAction.done,
                ),
              ),
              VerticalSpacing(124),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: SpaceButton(title: _buttonText, onTap: _onButtonPress),
              ),
              if (widget.destination ==
                  CreatePasswordDestination.createAccount) ...[
                VerticalSpacing(24),
                Center(child: GoToLoginText()),
                VerticalSpacing(24),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

enum CreatePasswordDestination { createAccount, forgotPassword }
