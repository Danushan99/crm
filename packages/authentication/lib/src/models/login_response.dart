import 'package:core/core.dart';
import 'user.dart';
import 'tokens.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginData extends Equatable {
  final User user;
  final Tokens tokens;

  const LoginData({
    required this.user,
    required this.tokens,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) => _$LoginDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataToJson(this);

  @override
  List<Object?> get props => [user, tokens];
}

@JsonSerializable()
class LoginResponse extends Equatable {
  final bool success;
  final String message;
  final LoginData? data;

  const LoginResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}
