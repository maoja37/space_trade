import 'package:equatable/equatable.dart';
import 'user_entity.dart';

class LoginEntity extends Equatable {
  final String token;
  final UserEntity user;

  const LoginEntity({
    required this.token,
    required this.user,
  });

  @override
  List<Object> get props => [token, user];
}
