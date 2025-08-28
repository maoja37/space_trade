// import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';
import 'package:space_trade_test/features/auth/data/models/requests/signup_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/signup_intiate_response.dart';
import 'package:space_trade_test/features/auth/domain/repositories/auth_repositories.dart';

part 'sign_up_state.dart';
part 'sign_up_cubit.freezed.dart';

@lazySingleton
class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepositories authRepositories;
  SignUpCubit(this.authRepositories) : super(SignUpState.initial());

  Future<void> initiateSignup(String email) async {
    emit(SignUpState.initiateLoading());
    final result = await authRepositories.signupInitiate(email);

    result.fold(
      (failure) => emit(SignUpState.initiateError(failure.errorMessage)),
      (data) => emit(SignUpState.initiateSuccess(data)),
    );
  }

  Future<void> completeSignUp(SignUpCompleteRequest request) async {
    emit(SignUpState.completeLoading());
    final result = await authRepositories.signupComplete(request);

    result.fold(
      (failure) => emit(SignUpState.completeError(failure.errorMessage)),
      (data) => emit(SignUpState.completeSuccess(data)),
    );
  }
}
