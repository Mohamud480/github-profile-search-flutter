class User {
  final String login;
  final int id;
  final String avatarUrl;
  final String htmlUrl;
  final String? name;
  final String? bio;
  final String? location;
  final int publicRepos;
  final int followers;
  final int following;

  User({
    required this.login,
    required this.id,
    required this.avatarUrl,
    required this.htmlUrl,
    this.name,
    this.bio,
    this.location,
    required this.publicRepos,
    required this.followers,
    required this.following,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      login: json['login'] ?? '',
      id: json['id'] ?? 0,
      avatarUrl: json['avatar_url'] ?? '',
      htmlUrl: json['html_url'] ?? '',
      name: json['name'],
      bio: json['bio'],
      location: json['location'],
      publicRepos: json['public_repos'] ?? 0,
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
    );
  }

  factory User.fromSearchJson(Map<String, dynamic> json) {
    return User(
      login: json['login'] ?? '',
      id: json['id'] ?? 0,
      avatarUrl: json['avatar_url'] ?? '',
      htmlUrl: json['html_url'] ?? '',
      name: null,
      bio: null,
      location: null,
      publicRepos: 0,
      followers: 0,
      following: 0,
    );
  }
}

