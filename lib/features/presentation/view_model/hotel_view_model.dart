class HotelViewModel {
  final String id;
  final String propertyName;
  final String? propertyImage;
  final String? offPercentage;
  final bool? isGoogleReviewPresent;
  final double? googleRating;
  final int? googleRatingUsersCount;
  final int? propertyStar;
  final String? propertyAddress;
  final String? currency;
  final String searchTag;
  final List<String>? amenities;
  final double markedPrice;
  final double? discountedPrice;

  const HotelViewModel({
    required this.id,
    required this.propertyName,
    required this.markedPrice,
    required this.searchTag,
    this.propertyImage,
    this.offPercentage,
    this.isGoogleReviewPresent,
    this.googleRating,
    this.googleRatingUsersCount,
    this.propertyStar,
    this.propertyAddress,
    this.currency,
    this.amenities,
    this.discountedPrice,
  });
}
