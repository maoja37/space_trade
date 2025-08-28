import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/core/widgets/num_pad_button.dart';
import 'package:space_trade_test/core/widgets/pinput_reusable_widget.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_complete_request.dart';
import 'package:space_trade_test/features/auth/presentation/common/create_password_screen.dart';
import 'package:space_trade_test/features/auth/presentation/login/cubit/login_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/registration/cubit/sign_up_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/select_country_mobile_screen.dart';

class OtpVerificationMobileScreen extends StatefulWidget {
  final String email;
  final OtpDestination destination;
  final String authId;
  final String token;
  const OtpVerificationMobileScreen({
    super.key,
    required this.email,
    required this.destination,
    this.authId = '',
    this.token = '',
  });

  @override
  State<OtpVerificationMobileScreen> createState() =>
      _OtpVerificationMobileScreenState();
}

class _OtpVerificationMobileScreenState
    extends State<OtpVerificationMobileScreen> {
  final TextEditingController _pinController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final FocusNode _pinFocusNode = FocusNode();
  ValueNotifier<bool> isEnable = ValueNotifier(false);

  @override
  void initState() {
    _pinFocusNode.requestFocus();

    super.initState();
  }

  @override
  void dispose() {
    _pinFocusNode.dispose();
    isEnable.dispose();
    super.dispose();
  }

  final int otpLength = 6;

  defaultPinTheme(BuildContext context) => PinTheme(
    height: 50,
    width: 50,
    textStyle: context.textTheme.headlineMedium!.copyWith(fontSize: 20),
    decoration: BoxDecoration(
      color: context.colorScheme.surface,
      border: Border.all(color: context.colorScheme.outlineVariant),
      borderRadius: BorderRadius.circular(10),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<SignUpCubit, SignUpState>(listener: (context, state) {}),
          BlocListener<LoginCubit, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                loginCompleteLoading: () => context.showLoader(),
                loginCompleteError: (error) {
                  context.hideLoader();
                  context.showCustomToast(
                    title: 'Error',
                    subtitle: error,
                    type: ToastType.error,
                  );
                },
                loginCompleteSuccess: (response) {
                  context.hideLoader();
                  context.showCustomToast(
                    title: 'Success',
                    subtitle: 'Login successfully',
                  );
                },
              );
            },
          ),
        ],
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SpaceTradeHeaderMobile(
                title: 'OTP Verification',
                subtitle:
                    'A 6-digit OTP code was sent to ${widget.email}. Input it below to continue',
              ),
              VerticalSpacing(22),
              PinputReusableWidget(
                defaultPinTheme: defaultPinTheme(context),
                focusNode: _pinFocusNode,
                readOnly: true,
                obscureText: true,
                length: 6,
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          width: 2,
                          height: 22,
                          color: context.colorScheme.outline,
                        ),
                      ],
                    ),
                  ],
                ),
                validator: (value) {
                  if (value.toString().length < 6) {
                    return 'must be at least 6 characters';
                  }
                  return null;
                },
                controller: _pinController,
                onCompleted: (v) {
                  _handleSuccessNavigation();
                  //  _handleOtpVerification();
                },
              ),
              VerticalSpacing(context.screenHeight * (140 / 812)),
              NumPadWidget(controller: _pinController, otpLength: otpLength),
              VerticalSpacing(20),
            ],
          ),
        ),
      ),
    );
  }

  // Handle OTP verification based on destination
  Future<void> _handleOtpVerification() async {
    if (!formKey.currentState!.validate() ||
        _pinController.text.isEmpty ||
        _pinController.text.length != otpLength) {
      return;
    }

    _pinFocusNode.unfocus();
    //  final otpCode = _pinController.text;

    switch (widget.destination) {
      case OtpDestination.createAccount:
        //      context.read<CreateAccountCubit>().verifyOtp(otpCode);
        break;
      case OtpDestination.login:
        //    context.read<LoginCubit>().verifyOtp(otpCode);
        break;
      case OtpDestination.forgotPassword:
        //    context.read<ForgotPasswordCubit>().verifyOtp(otpCode);
        break;
    }
  }

  // Handle navigation based on destination and success
  void _handleSuccessNavigation() {
    switch (widget.destination) {
      case OtpDestination.createAccount:
        // Navigate to country selection or next step in registration
        context.push(
          SelectCountryMobileScreen(
            signupParams: PreSignupParams(
              //_pinController.text,
              widget.token,
              email: widget.email,
              authId: widget.authId,
            ),
          ),
        );
        break;
      case OtpDestination.login:
        // Navigate to dashboard or home screen
        context.read<LoginCubit>().loginComplete(
          LoginCompleteRequest(
            email: widget.email,
            authId: widget.authId,
            otp: widget.token,
          ),
        );
        break;
      case OtpDestination.forgotPassword:
        // Navigate to reset password screen
        //  context.push('/reset-password');
        context.push(
          CreatePasswordScreen(
            destination: CreatePasswordDestination.forgotPassword,
            preSignupParams: PreSignupParams(
              widget.token,
              email: widget.email,
              authId: '',
            ),
          ),
        );
        break;
    }
  }

  // Handle resend OTP based on destination
  void _handleResendOtp() {
    switch (widget.destination) {
      case OtpDestination.createAccount:
        //     context.read<CreateAccountCubit>().resendOtp(widget.email);
        break;
      case OtpDestination.login:
        //     context.read<LoginCubit>().resendOtp(widget.email);
        break;
      case OtpDestination.forgotPassword:
        //   context.read<ForgotPasswordCubit>().resendOtp(widget.email);
        break;
    }
  }

  // Show success message
}

enum OtpDestination { createAccount, login, forgotPassword }

class PreSignupParams {
  final String email;
  final String authId;
  final String otp;
  const PreSignupParams(this.otp, {required this.email, required this.authId});

  const PreSignupParams.empty() : this('', email: '', authId: '');
}
