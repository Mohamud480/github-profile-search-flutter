class Follower {
  final String login;
  final int id;
  final String avatarUrl;
  final String htmlUrl;

  Follower({
    required this.login,
    required this.id,
    required this.avatarUrl,
    required this.htmlUrl,
  });

  factory Follower.fromJson(Map<String, dynamic> json) {
    return Follower(
      login: json['login'] ?? '',
      id: json['id'] ?? 0,
      avatarUrl: json['avatar_url'] ?? '',
      htmlUrl: json['html_url'] ?? '',
    );
  }
}

