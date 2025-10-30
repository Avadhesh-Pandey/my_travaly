part of 'hotels_bloc.dart';

abstract class HotelsListState extends Equatable {
  const HotelsListState();

  @override
  List<Object> get props => [];
}

class GettingHotelsListInitialStatus extends HotelsListState {}

class LoadingHotelsListStatus extends HotelsListState {}

class ErrorGettingHotelsListStatus extends HotelsListState {}

class HotelsListRetrievedSuccessfullyStatus extends HotelsListState {
  final List<HotelViewModel> hotels;
  const HotelsListRetrievedSuccessfullyStatus(this.hotels);
  @override
  List<Object> get props => [hotels];

}
