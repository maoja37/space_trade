import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_trade_test/core/injection/injection.dart';
import 'package:space_trade_test/features/auth/domain/repositories/auth_repositories.dart';
import 'package:space_trade_test/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/login/cubit/login_cubit.dart';
import 'package:space_trade_test/features/auth/presentation/registration/cubit/sign_up_cubit.dart';

class AppProvider extends StatelessWidget {
  final Widget child;
  const AppProvider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SignUpCubit>(
          create: (context) => SignUpCubit(locator<AuthRepositories>()),
        ),
        BlocProvider<ForgotPasswordCubit>(
          create: (context) => ForgotPasswordCubit(locator<AuthRepositories>()),
        ),
        BlocProvider<LoginCubit>(create: (context)=> LoginCubit(locator<AuthRepositories>())),
      ],
      child: child,
    );
  }
}
