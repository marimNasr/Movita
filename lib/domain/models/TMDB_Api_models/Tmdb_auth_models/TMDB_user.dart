class TmdbUser {
  final int accountId;
  final String username;
  final String name;

  TmdbUser({
    required this.accountId,
    required this.username,
    required this.name,
  });

  factory TmdbUser.fromJson(Map<String, dynamic> json) {
    return TmdbUser(
      accountId: json['id'],
      username: json['username'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': accountId, 'username': username, 'name': name};
  }
}
