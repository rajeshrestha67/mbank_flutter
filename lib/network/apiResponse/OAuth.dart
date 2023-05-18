class OAuth {
  OAuth({
    required this.accessToken,
    required this.tokenType,
    required this.refreshToken,
    required this.expiresIn,
    required this.scope,
  });

  OAuth.fromJson(dynamic json) {
    accessToken = json['access_token'];
    tokenType = json['token_type'];
    refreshToken = json['refresh_token'];
    expiresIn = json['expires_in'];
    scope = json['scope'];
  }

  String accessToken = "";
  String tokenType = "";
  String refreshToken = "";
  int expiresIn = 0;
  String? scope = "";

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['access_token'] = accessToken;
    map['token_type'] = tokenType;
    map['refresh_token'] = refreshToken;
    map['expires_in'] = expiresIn;
    map['scope'] = scope;
    return map;
  }
}
