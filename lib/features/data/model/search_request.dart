import 'package:my_travaly/features/data/model/search_auto_complete.dart';

class SearchRequest {
  final String action;
  final SearchAutoComplete searchAutoComplete;

  SearchRequest({
    this.action="searchAutoComplete",
    required this.searchAutoComplete,
  });

  factory SearchRequest.fromJson(Map<String, dynamic> json) {
    return SearchRequest(
      action: json['action'] as String,
      searchAutoComplete: SearchAutoComplete.fromJson(json['searchAutoComplete'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'action': action,
      'searchAutoComplete': searchAutoComplete.toJson(),
    };
  }
}