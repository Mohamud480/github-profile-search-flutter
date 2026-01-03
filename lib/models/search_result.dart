import 'user.dart';

class SearchResult {
  final int totalCount;
  final bool incompleteResults;
  final List<User> items;

  SearchResult({
    required this.totalCount,
    required this.incompleteResults,
    required this.items,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    var itemsList = json['items'] as List;
    List<User> usersList = itemsList
        .map((item) => User.fromSearchJson(item as Map<String, dynamic>))
        .toList();

    return SearchResult(
      totalCount: json['total_count'] ?? 0,
      incompleteResults: json['incomplete_results'] ?? false,
      items: usersList,
    );
  }
}

