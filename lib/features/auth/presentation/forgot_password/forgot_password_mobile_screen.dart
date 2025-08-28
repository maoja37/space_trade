import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';

class ForgotPasswordMobileScreen extends StatefulWidget {
  const ForgotPasswordMobileScreen({super.key});

  @override
  State<ForgotPasswordMobileScreen> createState() =>
      _ForgotPasswordMobileScreenState();
}

class _ForgotPasswordMobileScreenState
    extends State<ForgotPasswordMobileScreen> {
  TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  void _sendOtp() {
    if (_formKey.currentState!.validate()) {
      context.read<ForgotPasswordCubit>().forgotPassword(emailController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Form(
        key: _formKey,
        child: BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              forgotPasswordLoading: () => context.showLoader(),
              forgotPasswordError: (error) {
                context.hideLoader();
                context.showCustomToast(
                  title: 'Error',
                  subtitle: error,
                  type: ToastType.error,
                );
              },
              forgotPasswordSuccess: (response) {
                context.hideLoader();
                context.showCustomToast(
                  title: 'Success',
                  subtitle: 'OTP sent to ${emailController.text}',
                  type: ToastType.success,
                );
                context.push(
                  OtpVerificationMobileScreen(
                    email: emailController.text,
                    destination: OtpDestination.forgotPassword,
                    token: response.otp!,
                  ),
                );
              },
            );
          },
          child: Column(
            children: [
              SpaceTradeHeaderMobile(
                showBackButton: Navigator.of(context).canPop(),
                step: '1',
                totalSteps: '2',
                title: 'Forgot password?',
                subtitle: 'Enter your email to reset it.',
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
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: context.colorScheme.outline,
                  ),
                ),
              ),
              VerticalSpacing(context.screenHeight * (400 / 812)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: SpaceButton(
                  title: 'Send OTP',
                  onTap: () {
                    _sendOtp();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
