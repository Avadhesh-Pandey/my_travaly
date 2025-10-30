import 'package:dartz/dartz.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/features/data/datasource/remote/hotels_remote_data_source.dart';
import 'package:my_travaly/features/domain/repositories/hotels_repository.dart';

import '../model/hotels_list_model.dart';

class HotelsRepositoryImpl implements HotelsRepository {
  final HotelsDataSource remoteDataSource;

  HotelsRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, List<Hotel>>> getHotels(int page) async {
    try {
      var response = await remoteDataSource.getHotels(page);
      return right(response??[]);
    } catch (e) {
      throw APIFailure("API failure");
    }
  }

  @override
  Future<Either<Failure, List<Hotel>?>> searchHotels(String searchedText) async {
    try {
      var response = await remoteDataSource.searchHotels(searchedText);
      return right(response??[]);
    } catch (e) {
      throw APIFailure("API failure");
    }
  }
}
