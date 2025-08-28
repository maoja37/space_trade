part of 'forgot_password_cubit.dart';

@freezed
class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState.initial() = _Initial;

  const factory ForgotPasswordState.forgotPasswordLoading() =
      ForgotPasswordLoading;
    const factory ForgotPasswordState.forgotPasswordSuccess(ForgotPasswordResponse response) =
      ForgotPasswordSuccess;
    const factory ForgotPasswordState.forgotPasswordError(String error) =
      ForgotPasswordError;

    const factory ForgotPasswordState.resetPasswordLoading() =
      ResetPasswordLoading;
    const factory ForgotPasswordState.resetPasswordSuccess(String message) =
      ResetPasswordSuccess;
    const factory ForgotPasswordState.resetPasswordError(String error) =
      ResetPasswordError;
}
