import 'package:injectable/injectable.dart';
import 'package:space_trade_test/core/app_storage/app_storage.dart';
import 'package:space_trade_test/core/injection/injection.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';

abstract class AuthLocalDatasources {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> saveUserModel(UserModel user);
  Future<UserModel?> getUserModel();
}

@LazySingleton(as: AuthLocalDatasources)
class AuthLocalDatasourcesImpl implements AuthLocalDatasources {
  final _appStorage = locator<AppStorage>();
  @override
  Future<void> saveToken(String token) async {
    await _appStorage.saveToken(token);
  }

  @override
  Future<String?> getToken() async {
    return _appStorage.token;
  }

  @override
  Future<void> saveUserModel(UserModel user) async {
    _appStorage.saveCustomerUserData(user);
  }

  @override
  Future<UserModel?> getUserModel() async {
    return _appStorage.getCustomerUserData();
  }

}
