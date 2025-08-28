// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_local_datasources.dart'
    as _i871;
import '../../features/auth/data/datasources/auth_remote_datasources.dart'
    as _i571;
import '../../features/auth/data/repositories/auth_repositories_impl.dart'
    as _i394;
import '../../features/auth/domain/repositories/auth_repositories.dart'
    as _i962;
import '../../features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart'
    as _i244;
import '../../features/auth/presentation/registration/cubit/sign_up_cubit.dart'
    as _i767;
import '../app_storage/app_storage.dart' as _i484;
import '../network/network_provider.dart' as _i335;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt initDependencies(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  gh.lazySingleton<_i484.AppStorage>(() => _i484.AppStorage());
  gh.lazySingleton<_i571.AuthRemoteDatasources>(
    () => _i571.AuthRemoteDatasourcesImpl(),
  );
  gh.lazySingleton<_i335.NetworkProvider>(() => _i335.NetworkProviderImpl());
  gh.lazySingleton<_i871.AuthLocalDatasources>(
    () => _i871.AuthLocalDatasourcesImpl(),
  );
  gh.lazySingleton<_i962.AuthRepositories>(
    () => _i394.AuthRepositoriesImpl(
      authLocalDatasources: gh<_i871.AuthLocalDatasources>(),
      authRemoteDatasources: gh<_i571.AuthRemoteDatasources>(),
    ),
  );
  gh.lazySingleton<_i767.SignUpCubit>(
    () => _i767.SignUpCubit(gh<_i962.AuthRepositories>()),
  );
  gh.lazySingleton<_i244.ForgotPasswordCubit>(
    () => _i244.ForgotPasswordCubit(gh<_i962.AuthRepositories>()),
  );
  return getIt;
}
