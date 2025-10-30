import 'package:flutter/material.dart';

class AmenitiesChip extends StatelessWidget {
  final String amenity;

  const AmenitiesChip(this.amenity, {super.key});

  @override
  Widget build(BuildContext context) {
    String? amenityName = getAmenityName(amenity);
    if (amenityName == null) return SizedBox.shrink();
    IconData? amenityIcon = getAmenityIcon(amenity);
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.grey.shade200),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      margin: EdgeInsets.only(top: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          amenityIcon!=null?Icon(amenityIcon, size: 12):SizedBox.shrink(),
          SizedBox(width: 4),
          Text(amenityName, style: TextStyle(fontSize: 10))],
      ),
    );
  }

  IconData? getAmenityIcon(String amenity) {
    switch (amenity) {
      case 'coupleFriendly':
        return Icons.group;
      case 'suitableForChildren':
        return Icons.child_friendly;
      case 'bachularsAllowed':
        return Icons.man;
      case 'freeWifi':
        return Icons.wifi;
      case "freeCancellation":
        return Icons.edit_attributes;
      case "petsAllowed":
        return Icons.pets;
      default:
        return null;
    }
  }

  String? getAmenityName(String amenity) {
    switch (amenity) {
      case 'coupleFriendly':
        return 'Couple friendly';
      case 'suitableForChildren':
        return 'Suitable for children';
      case 'bachularsAllowed':
        return 'Bachelors allowed';
      case 'freeWifi':
        return 'Free WiFi';
      case "freeCancellation":
        return "Free cancellation";
      case "petsAllowed":
        return "Pets allowed";
      default:
        return null;
    }
  }
}
