import 'package:dartz/dartz.dart';
import 'package:my_travaly/core/error/failure.dart';

import '../../data/model/hotels_list_model.dart';

abstract class HotelsRepository {
  Future<Either<Failure, List<Hotel>?>> getHotels(int page);
  Future<Either<Failure, List<Hotel>?>> searchHotels(String searchedText);
}
