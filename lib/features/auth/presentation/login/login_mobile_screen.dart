import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/space_button.dart';
import 'package:space_trade_test/core/widgets/space_scaffold.dart';
import 'package:space_trade_test/core/widgets/space_textfield.dart';
import 'package:space_trade_test/core/widgets/space_trade_header_mobile.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_initiate_request.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/forgot_password/forgot_password_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/login/cubit/login_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/signup_email_mobile_screen.dart';

class LoginMobileScreen extends StatefulWidget {
  const LoginMobileScreen({super.key});

  @override
  State<LoginMobileScreen> createState() => _LoginMobileScreenState();
}

class _LoginMobileScreenState extends State<LoginMobileScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  void _navigateToSignup() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => SignupEmailMobileScreen()));
  }

  void _forgotPassword() {
    context.push(ForgotPasswordMobileScreen());
  }

  void _handleLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<LoginCubit>().loginInitiate(
        LoginRequest(
          email: emailController.text,
          password: passwordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      wrapWithScrollableParent: false,
      body: Form(
        key: _formKey,
        child: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              loginInitiateLoading: () {
                context.showLoader();
              },
              loginInitiateError: (error) {
                context.hideLoader();
                context.showCustomToast(
                  title: 'Error',
                  subtitle: error,
                  type: ToastType.error,
                );
              },
              loginInitiateSuccess: (response) {
                context.hideLoader();
                context.showCustomToast(
                  title: 'Success',
                  subtitle: 'OTP has been sent to ${emailController.text}',
                  type: ToastType.success,
                );
                context.push(
                  OtpVerificationMobileScreen(
                    email: emailController.text,
                    destination: OtpDestination.login,
                    authId: response.id!,
                    token: response.token!,
                  ),
                );
              },
            );
          },
          child: Column(
            children: [
              SpaceTradeHeaderMobile(
                showBackButton: true,
                title: 'Login',
                subtitle:
                    'We\'re glad to have you here again. Log into your account',
              ),
              const VerticalSpacing(32),

              // Email Field
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Email', style: context.textTheme.labelMedium),
                ),
              ),
              const VerticalSpacing(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SpaceTextField(
                  controller: emailController,
                  hintText: 'E.g xxxx@mail.com',
                  validate: true,
                  customValidator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: context.colorScheme.outline,
                  ),
                ),
              ),
              const VerticalSpacing(24),

              // Password Field
              Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Enter password',
                    style: context.textTheme.labelMedium,
                  ),
                ),
              ),
              const VerticalSpacing(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SpaceTextField(
                  controller: passwordController,
                  hintText: 'Type password here',
                  isPassword: true,
                  validate: true,
                  customValidator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: context.colorScheme.outline,
                  ),
                ),
              ),
              const VerticalSpacing(16),

              // Forgot Password
              Padding(
                padding: const EdgeInsets.only(right: 24),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: _forgotPassword,
                    child: Text(
                      'Forgot Password?',
                      style: context.textTheme.labelMedium!.copyWith(
                        color: context.colorScheme.outline,
                      ),
                    ),
                  ),
                ),
              ),

              // Flexible spacing to push button towards bottom
              Expanded(child: Container()),

              // Login Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SpaceButton(title: 'Log in', onTap: _handleLogin),
              ),
              const VerticalSpacing(24),

              // Don't have account link
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'I don\'t have account! ',
                      style: context.textTheme.labelLarge!.copyWith(
                        color: context.colorScheme.outline,
                      ),
                    ),
                    TextSpan(
                      text: "Create account",
                      style: context.textTheme.labelLarge!.copyWith(
                        color: context.colorScheme.primary,
                      ),
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              _navigateToSignup();
                            },
                    ),
                  ],
                ),
              ),
              const VerticalSpacing(32),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
