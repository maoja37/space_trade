part of 'sign_up_cubit.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState.initial() = _Initial;

  const factory SignUpState.initiateLoading() = _InitiateLoading;
  const factory SignUpState.initiateSuccess(SignupIntiateResponse res) = _InitiateSuccess;
  const factory SignUpState.initiateError(String message) = _InitiateError;

  const factory SignUpState.completeLoading() = _CompleteLoading;
  const factory SignUpState.completeSuccess(LoginModel loginModel) = _CompleteSuccess;
  const factory SignUpState.completeError(String message) = _CompleteError;
}
