class SearchAutoComplete {
  final String inputText;
  final List<String> searchType;
  final int limit;

  SearchAutoComplete({
    required this.inputText,
    this.searchType = const [
      "byCity",
      "byState",
      "byCountry",
      "byRandom",
      "byPropertyName"
    ],
    required this.limit,
  });

  factory SearchAutoComplete.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? rawList = json['searchType'] as List<dynamic>?;

    return SearchAutoComplete(
      inputText: json['inputText'] as String,
      searchType: rawList != null
          ? rawList.map((e) => e as String).toList()
          : const [],
      limit: json['limit'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inputText': inputText,
      'searchType': searchType,
      'limit': limit,
    };
  }
}