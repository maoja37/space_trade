import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_initiate_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/signup_intiate_response.dart';
import 'package:space_trade_test/features/auth/domain/repositories/auth_repositories.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

@lazySingleton
class LoginCubit extends Cubit<LoginState> {
  final AuthRepositories authRepositories;
  LoginCubit(this.authRepositories) : super(LoginState.initial());

  Future<void> loginInitiate(LoginRequest request) async {
    emit(LoginState.loginInitiateLoading());
    final response = await authRepositories.loginInitiate(request);

    response.fold(
      (l) => emit(LoginState.loginInitiateError(l.errorMessage)),
      (r) => emit(LoginState.loginInitiateSuccess(r)),
    );
  }

  Future<void> loginComplete(LoginCompleteRequest request) async {
    emit(LoginState.loginCompleteLoading());
    final response = await authRepositories.loginComplete(request);

    response.fold(
      (l) => emit(LoginState.loginCompleteError(l.errorMessage)),
      (r) => emit(LoginState.loginCompleteSuccess(r)),
    );
}
}
