import 'package:dartz/dartz.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/core/usecases/usecase.dart';
import 'package:my_travaly/features/data/model/hotels_list_model.dart';
import 'package:my_travaly/features/domain/repositories/hotels_repository.dart';

class HotelsUseCase implements UseCase<List<Hotel>?, int> {
  final HotelsRepository hotelsRepository;

  HotelsUseCase(this.hotelsRepository);

  @override
  Future<Either<Failure, List<Hotel>?>> call(int page) async {
    return hotelsRepository.getHotels(page);
  }
}

class SearchHotelsUseCase implements UseCase<List<Hotel>?, String> {
  final HotelsRepository hotelsRepository;

  SearchHotelsUseCase(this.hotelsRepository);

  @override
  Future<Either<Failure, List<Hotel>?>> call(String text) async {
    return hotelsRepository.searchHotels(text);
  }
}
