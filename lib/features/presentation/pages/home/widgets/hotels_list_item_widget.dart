import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_travaly/features/presentation/pages/home/widgets/amenities_chip.dart';
import 'package:my_travaly/features/presentation/view_model/hotel_view_model.dart';

class HotelsListItemWidget extends StatelessWidget {
  final HotelViewModel hotel;

  const HotelsListItemWidget(this.hotel, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(left: 12.w,right: 12.w,top: 16.h),child: Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)), // Adjust the radius as needed
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  height: 120.h,
                  width: double.maxFinite,
                  fit: BoxFit.cover,
                  imageUrl: hotel.propertyImage ?? '',
                  placeholder: (context, url) => const Icon(Icons.image),
                  errorWidget: (context, url, error) => const Icon(Icons.broken_image),
                ),
              ),

              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: EdgeInsetsGeometry.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(
                    "${hotel.offPercentage ?? 0}% OFF",
                    style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              (hotel.isGoogleReviewPresent ?? false)
                  ? Positioned.fill(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white70,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: EdgeInsetsGeometry.all(12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/google.png', width: 12, height: 12),
                        Icon(Icons.star_rounded, color: Theme.of(context).colorScheme.secondary, size: 24),
                        Text(
                          "${hotel.googleRating}",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          " (${hotel.googleRatingUsersCount})",
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),
              )
                  : SizedBox.shrink(),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        hotel.propertyName,
                        maxLines: 3,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.filled((hotel.propertyStar ?? 0).toInt(), 0, growable: false).map((
                          item,
                          ) {
                        return Icon(Icons.star_rounded, size: 24, color: Theme.of(context).colorScheme.secondary);
                      }).toList(),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: Colors.black87),
                    SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        "${hotel.propertyAddress}",
                        maxLines: 3,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.start,
                  children: (hotel.amenities??[]).map((String amenity) {
                    return AmenitiesChip(amenity);
                  }).toList(),
                ),
                Divider(height: 32, color: Colors.grey),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${hotel.currency}${hotel.markedPrice}",
                            style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              text: "${hotel.currency}${hotel.discountedPrice}",
                              style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.primary),
                              children: <TextSpan>[
                                TextSpan(
                                  text: ' /night',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(onPressed: () {},
                        child: Text("View")),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),);
  }
}
