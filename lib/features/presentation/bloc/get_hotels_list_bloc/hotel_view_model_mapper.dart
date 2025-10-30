import 'package:my_travaly/features/data/model/hotels_list_model.dart';
import 'package:my_travaly/features/presentation/view_model/hotel_view_model.dart';

class HotelViewModelMapper {
   List<HotelViewModel> fromEntity(List<Hotel> hotels) {
    return hotels.map((hotel) {
      return HotelViewModel(
        id: hotel.propertyCode ?? "",
        propertyName: hotel.propertyName ?? "-",
        markedPrice: (hotel.markedPrice?.amount ?? 0).toDouble(),
        propertyImage: hotel.propertyImage ?? "",
        offPercentage: getDiscountPercentage(hotel) ?? "0",
        isGoogleReviewPresent: hotel.googleReview?.reviewPresent ?? false,
        googleRating: (hotel.googleReview?.data?.overallRating??0).toDouble(),
        googleRatingUsersCount:  (hotel.googleReview?.data?.totalUserRating??0).toInt(),
        propertyStar: hotel.propertyStar?.toInt(),
        propertyAddress: hotel.propertyAddress?.street ?? "",
        amenities: getAmenities(hotel.propertyPoliciesAndAmmenities?.data),
        discountedPrice: (hotel.staticPrice?.amount ?? 0).toDouble(),
        currency: hotel.staticPrice?.currencySymbol ?? "",
        searchTag: "${hotel.propertyName?.toLowerCase()}, ${hotel.propertyAddress?.street?.toLowerCase()}, ${hotel.propertyAddress?.city?.toLowerCase()}, ${hotel.propertyAddress?.state?.toLowerCase()}, ${hotel.propertyAddress?.country?.toLowerCase()} "
      );
    }).toList();
  }

  List<String> getAmenities(PropertyPoliciesAndAmmenitiesData? data) {
    List<String> trueBooleanKeys = [];
    if (data != null) {
      data.toJson().forEach((key, value) {
        if (value is bool && value == true) {
          trueBooleanKeys.add(key);
        }
      });
    }
    return trueBooleanKeys;
  }

  String? getDiscountPercentage(Hotel hotel) {
    if (hotel.markedPrice != null && hotel.staticPrice != null) {
      double discount =
          (hotel.markedPrice!.amount! - hotel.staticPrice!.amount!) / hotel.markedPrice!.amount!;
      return (discount * 100).toStringAsFixed(0);
    }
    return null;
  }
}
