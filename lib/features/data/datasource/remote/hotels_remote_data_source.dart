import 'dart:async';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/features/data/datasource/remote/network/api_services.dart';
import '../../model/hotels_list_model.dart';

abstract class HotelsDataSource {
  Future<List<Hotel>?> getHotels(int page);
  Future<List<Hotel>?> searchHotels(String searchedText);
}

class HotelsRemoteDataSourceImpl implements HotelsDataSource {
  final ApiServices apiServices;

  HotelsRemoteDataSourceImpl({
    required this.apiServices,
  });

  @override
  Future<List<Hotel>?> getHotels(int page) async {
    try {
      var response = await apiServices.getHotelsList(page);
      return HotelsListModel.fromJson(response.data).data!;
    } catch (e) {
      throw APIFailure("API failure");
    }
  }

  @override
  Future<List<Hotel>?> searchHotels(String searchedText) async {
    try {
      var response = await apiServices.searchHotels(searchedText);
      return HotelsListModel.fromJson(response.data).data!;
    } catch (e) {
      throw APIFailure("API failure");
    }
  }
}
