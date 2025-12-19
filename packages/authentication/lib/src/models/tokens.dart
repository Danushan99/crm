import 'package:core/core.dart';

part 'tokens.g.dart';

@JsonSerializable()
class Tokens extends Equatable {
  final String accessToken;
  final String refreshToken;
  final String expiresIn;

  const Tokens({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
  });

  factory Tokens.fromJson(Map<String, dynamic> json) => _$TokensFromJson(json);

  Map<String, dynamic> toJson() => _$TokensToJson(this);

  @override
  List<Object?> get props => [accessToken, refreshToken, expiresIn];
}
