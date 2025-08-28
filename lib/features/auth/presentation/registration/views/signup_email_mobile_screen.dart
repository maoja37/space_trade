import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/registration/cubit/sign_up_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/widgets/go_to_login_text.dart';
import 'package:url_launcher/url_launcher.dart';

class SignupEmailMobileScreen extends StatefulWidget {
  const SignupEmailMobileScreen({super.key});

  @override
  State<SignupEmailMobileScreen> createState() =>
      _SignupEmailMobileScreenState();
}

class _SignupEmailMobileScreenState extends State<SignupEmailMobileScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  final tempOtp = '';

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  _initiateSignupProcess() {
    if (_formKey.currentState!.validate()) {
      context.read<SignUpCubit>().initiateSignup(emailController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Form(
        key: _formKey,
        child: BlocListener<SignUpCubit, SignUpState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              initiateLoading: () => context.showLoader(),
              initiateError: (message) {
                context.hideLoader();
                context.showCustomToast(
                  title: 'Error Occured',
                  subtitle: message,
                  type: ToastType.error,
                );
                message.log();
              },
              initiateSuccess: (res) {
                context.hideLoader();
                context.push(
                  OtpVerificationMobileScreen(
                    email: emailController.text,
                    destination: OtpDestination.createAccount,
                    authId: res.id!,
                    token: res.token!,
                  ),
                );
              },
            );
          },
          child: Column(
            children: [
              SpaceTradeHeaderMobile(
                showBackButton: Navigator.of(context).canPop(),
                title: 'Create Account',
                subtitle:
                    'Let’s get you registered to SpaceTrade and start trading.',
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
              VerticalSpacing(context.screenHeight * (326 / 812)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: SpaceButton(
                  title: 'Proceed',
                  onTap: () {
                    _initiateSignupProcess();
                  },
                ),
              ),
              VerticalSpacing(24),
              GoToLoginText(),
              VerticalSpacing(24),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'By clicking on “Proceed”, You agree to our',
                  style: context.textTheme.bodyMedium!.copyWith(
                    color: context.colorScheme.outline,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms\nof service',
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              launchURLtoExternalApplication(
                                'https://getspacetrade.com/terms',
                              );
                            },
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: context.colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              launchURLtoExternalApplication(
                                'https://getspacetrade.com/privacy',
                              );
                            },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

  static Future<void> launchURLtoExternalApplication(String? urlString) async {
    if (urlString == null) return;

    final Uri? url = Uri.tryParse(urlString);
    if (url == null) return;

    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch $url: $e');
    }
  }
}
