import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:my_travaly/features/domain/usecases/hotels_usecase.dart';
import 'package:my_travaly/features/presentation/bloc/get_hotels_list_bloc/hotel_view_model_mapper.dart';
import 'package:my_travaly/features/presentation/view_model/hotel_view_model.dart';

part 'hotels_event.dart';
part 'hotels_state.dart';

class GetHotelsListBloc extends Bloc<HotelsListEvent, HotelsListState> {
  final HotelsUseCase getHotelsUseCase;
  final SearchHotelsUseCase searchHotelsUseCase;
  List<HotelViewModel> hotelsList = [];

  GetHotelsListBloc({required this.getHotelsUseCase, required this.searchHotelsUseCase})
    : super(GettingHotelsListInitialStatus()) {
    on<HotelsListEvent>((event, emit) async {
      if (event is GetHotelsListEvent) {
        emit(LoadingHotelsListStatus());
        if (hotelsList.isNotEmpty) {
          emit(HotelsListRetrievedSuccessfullyStatus(hotelsList));
        } else {
          final failureOrSuccessGettingTopAlbumsStatus = await getHotelsUseCase(event.page);
          failureOrSuccessGettingTopAlbumsStatus.fold((failure) => emit(ErrorGettingHotelsListStatus()), (
            hotels,
          ) {
            hotelsList = HotelViewModelMapper().fromEntity(hotels ?? []);
            return emit(HotelsListRetrievedSuccessfullyStatus(hotelsList));
          });
        }
      }
    });

    on<SearchHotelsEvent>((event, emit) async {
      emit(LoadingHotelsListStatus());
      final List<HotelViewModel> filter = hotelsList.where((hotel) {
        debugPrint(
          "filter:  ${hotel.propertyName}, ${event.searchedText}, ${hotel.propertyName.toLowerCase().contains(event.searchedText.toLowerCase())}",
        );
        return (hotel.searchTag.contains(event.searchedText.toLowerCase()));
      }).toList();
      debugPrint("filter: $filter");
      emit(HotelsListRetrievedSuccessfullyStatus(filter));

      ///Commented api search as search results were not in expected format
      // final failureOrSuccessGettingTopAlbumsStatus = await searchHotelsUseCase(event.searchedText);
      // failureOrSuccessGettingTopAlbumsStatus.fold(
      //       (failure) => emit(ErrorGettingHotelsListStatus()),
      //       (hotels) => emit(HotelsListRetrievedSuccessfullyStatus(HotelViewModelMapper().fromEntity(hotels??[]))),
      // );
    });
  }
}
