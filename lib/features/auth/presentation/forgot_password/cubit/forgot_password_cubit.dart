import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:space_trade_test/features/auth/data/models/requests/reset_password_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/forgot_password_response.dart';
import 'package:space_trade_test/features/auth/domain/repositories/auth_repositories.dart';

part 'forgot_password_cubit.freezed.dart';
part 'forgot_password_state.dart';

@lazySingleton
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final AuthRepositories authRepositories;
  ForgotPasswordCubit(this.authRepositories)
    : super(ForgotPasswordState.initial());

  Future<void> forgotPassword(String email) async {
    emit(ForgotPasswordState.forgotPasswordLoading());

    final response = await authRepositories.forgotPassword(email);
    response.fold(
      (l) => emit(ForgotPasswordState.forgotPasswordError(l.errorMessage)),
      (r) => emit(ForgotPasswordState.forgotPasswordSuccess(r)),
    );
  }

  Future<void> resetPassword(ResetPasswordRequest request) async {
    emit(ForgotPasswordState.resetPasswordLoading());

    final response = await authRepositories.resetPassword(request);
    response.fold(
      (l) => emit(ForgotPasswordState.resetPasswordError(l.errorMessage)),
      (r) => emit(ForgotPasswordState.resetPasswordSuccess(r)),
    );
  }
}
