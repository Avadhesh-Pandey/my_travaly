part of 'hotels_bloc.dart';

abstract class HotelsListEvent extends Equatable {
  const HotelsListEvent();

  @override
  List<Object> get props => [];
}

class GetHotelsListEvent extends HotelsListEvent {
  final int page;
  const GetHotelsListEvent({this.page=0});
  @override
  List<Object> get props => [page];

}

class SearchHotelsEvent extends HotelsListEvent {
  final String searchedText;
  const SearchHotelsEvent({required this.searchedText});
  @override
  List<Object> get props => [searchedText];

}
