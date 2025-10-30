class HotelsListModel {
  HotelsListModel({
      this.status, 
      this.message, 
      this.responseCode, 
      this.data,});

  HotelsListModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    responseCode = json['responseCode'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Hotel.fromJson(v));
      });
    }
  }
  bool? status;
  String? message;
  num? responseCode;
  List<Hotel>? data;
HotelsListModel copyWith({  bool? status,
  String? message,
  num? responseCode,
  List<Hotel>? data,
}) => HotelsListModel(  status: status ?? this.status,
  message: message ?? this.message,
  responseCode: responseCode ?? this.responseCode,
  data: data ?? this.data,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    map['responseCode'] = responseCode;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Hotel {
  Hotel({
      this.propertyName, 
      this.propertyStar, 
      this.propertyImage, 
      this.propertyCode, 
      this.propertyType, 
      this.propertyPoliciesAndAmmenities, 
      this.markedPrice, 
      this.staticPrice, 
      this.googleReview, 
      this.propertyUrl, 
      this.propertyAddress,});

  Hotel.fromJson(dynamic json) {
    propertyName = json['propertyName'];
    propertyStar = json['propertyStar'];
    propertyImage = json['propertyImage'];
    propertyCode = json['propertyCode'];
    propertyType = json['propertyType'];
    propertyPoliciesAndAmmenities = json['propertyPoliciesAndAmmenities'] != null ? PropertyPoliciesAndAmmenities.fromJson(json['propertyPoliciesAndAmmenities']) : null;
    markedPrice = json['markedPrice'] != null ? MarkedPrice.fromJson(json['markedPrice']) : null;
    staticPrice = json['staticPrice'] != null ? StaticPrice.fromJson(json['staticPrice']) : null;
    googleReview = json['googleReview'] != null ? GoogleReview.fromJson(json['googleReview']) : null;
    propertyUrl = json['propertyUrl'];
    propertyAddress = json['propertyAddress'] != null ? PropertyAddress.fromJson(json['propertyAddress']) : null;
  }
  String? propertyName;
  num? propertyStar;
  String? propertyImage;
  String? propertyCode;
  String? propertyType;
  PropertyPoliciesAndAmmenities? propertyPoliciesAndAmmenities;
  MarkedPrice? markedPrice;
  StaticPrice? staticPrice;
  GoogleReview? googleReview;
  String? propertyUrl;
  PropertyAddress? propertyAddress;
  Hotel copyWith({  String? propertyName,
  num? propertyStar,
  String? propertyImage,
  String? propertyCode,
  String? propertyType,
  PropertyPoliciesAndAmmenities? propertyPoliciesAndAmmenities,
  MarkedPrice? markedPrice,
  StaticPrice? staticPrice,
  GoogleReview? googleReview,
  String? propertyUrl,
  PropertyAddress? propertyAddress,
}) => Hotel(  propertyName: propertyName ?? this.propertyName,
  propertyStar: propertyStar ?? this.propertyStar,
  propertyImage: propertyImage ?? this.propertyImage,
  propertyCode: propertyCode ?? this.propertyCode,
  propertyType: propertyType ?? this.propertyType,
  propertyPoliciesAndAmmenities: propertyPoliciesAndAmmenities ?? this.propertyPoliciesAndAmmenities,
  markedPrice: markedPrice ?? this.markedPrice,
  staticPrice: staticPrice ?? this.staticPrice,
  googleReview: googleReview ?? this.googleReview,
  propertyUrl: propertyUrl ?? this.propertyUrl,
  propertyAddress: propertyAddress ?? this.propertyAddress,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['propertyName'] = propertyName;
    map['propertyStar'] = propertyStar;
    map['propertyImage'] = propertyImage;
    map['propertyCode'] = propertyCode;
    map['propertyType'] = propertyType;
    if (propertyPoliciesAndAmmenities != null) {
      map['propertyPoliciesAndAmmenities'] = propertyPoliciesAndAmmenities?.toJson();
    }
    if (markedPrice != null) {
      map['markedPrice'] = markedPrice?.toJson();
    }
    if (staticPrice != null) {
      map['staticPrice'] = staticPrice?.toJson();
    }
    if (googleReview != null) {
      map['googleReview'] = googleReview?.toJson();
    }
    map['propertyUrl'] = propertyUrl;
    if (propertyAddress != null) {
      map['propertyAddress'] = propertyAddress?.toJson();
    }
    return map;
  }

}

class PropertyAddress {
  PropertyAddress({
      this.street, 
      this.city, 
      this.state, 
      this.country, 
      this.zipcode, 
      this.mapAddress, 
      this.latitude, 
      this.longitude,});

  PropertyAddress.fromJson(dynamic json) {
    street = json['street'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    zipcode = json['zipcode'];
    mapAddress = json['map_address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }
  String? street;
  String? city;
  String? state;
  String? country;
  String? zipcode;
  String? mapAddress;
  num? latitude;
  num? longitude;
PropertyAddress copyWith({  String? street,
  String? city,
  String? state,
  String? country,
  String? zipcode,
  String? mapAddress,
  num? latitude,
  num? longitude,
}) => PropertyAddress(  street: street ?? this.street,
  city: city ?? this.city,
  state: state ?? this.state,
  country: country ?? this.country,
  zipcode: zipcode ?? this.zipcode,
  mapAddress: mapAddress ?? this.mapAddress,
  latitude: latitude ?? this.latitude,
  longitude: longitude ?? this.longitude,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['street'] = street;
    map['city'] = city;
    map['state'] = state;
    map['country'] = country;
    map['zipcode'] = zipcode;
    map['map_address'] = mapAddress;
    map['latitude'] = latitude;
    map['longitude'] = longitude;
    return map;
  }

}

class GoogleReview {
  GoogleReview({
      this.reviewPresent, 
      this.data,});

  GoogleReview.fromJson(dynamic json) {
    reviewPresent = json['reviewPresent'];
    data = json['data'] != null ? GoogleReviewData.fromJson(json['data']) : null;
  }
  bool? reviewPresent;
  GoogleReviewData? data;
GoogleReview copyWith({  bool? reviewPresent,
  GoogleReviewData? data,
}) => GoogleReview(  reviewPresent: reviewPresent ?? this.reviewPresent,
  data: data ?? this.data,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['reviewPresent'] = reviewPresent;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class GoogleReviewData {
  GoogleReviewData({
      this.overallRating, 
      this.totalUserRating, 
      this.withoutDecimal,});

  GoogleReviewData.fromJson(dynamic json) {
    overallRating = json['overallRating'];
    totalUserRating = json['totalUserRating'];
    withoutDecimal = json['withoutDecimal'];
  }
  num? overallRating;
  num? totalUserRating;
  num? withoutDecimal;
  GoogleReviewData copyWith({  num? overallRating,
  num? totalUserRating,
  num? withoutDecimal,
}) => GoogleReviewData(  overallRating: overallRating ?? this.overallRating,
  totalUserRating: totalUserRating ?? this.totalUserRating,
  withoutDecimal: withoutDecimal ?? this.withoutDecimal,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['overallRating'] = overallRating;
    map['totalUserRating'] = totalUserRating;
    map['withoutDecimal'] = withoutDecimal;
    return map;
  }

}

class StaticPrice {
  StaticPrice({
      this.amount, 
      this.displayAmount, 
      this.currencyAmount, 
      this.currencySymbol,});

  StaticPrice.fromJson(dynamic json) {
    amount = json['amount'];
    displayAmount = json['displayAmount'];
    currencyAmount = json['currencyAmount'];
    currencySymbol = json['currencySymbol'];
  }
  num? amount;
  String? displayAmount;
  String? currencyAmount;
  String? currencySymbol;
StaticPrice copyWith({  num? amount,
  String? displayAmount,
  String? currencyAmount,
  String? currencySymbol,
}) => StaticPrice(  amount: amount ?? this.amount,
  displayAmount: displayAmount ?? this.displayAmount,
  currencyAmount: currencyAmount ?? this.currencyAmount,
  currencySymbol: currencySymbol ?? this.currencySymbol,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = amount;
    map['displayAmount'] = displayAmount;
    map['currencyAmount'] = currencyAmount;
    map['currencySymbol'] = currencySymbol;
    return map;
  }

}

class MarkedPrice {
  MarkedPrice({
      this.amount, 
      this.displayAmount, 
      this.currencyAmount, 
      this.currencySymbol,});

  MarkedPrice.fromJson(dynamic json) {
    amount = json['amount'];
    displayAmount = json['displayAmount'];
    currencyAmount = json['currencyAmount'];
    currencySymbol = json['currencySymbol'];
  }
  num? amount;
  String? displayAmount;
  String? currencyAmount;
  String? currencySymbol;
MarkedPrice copyWith({  num? amount,
  String? displayAmount,
  String? currencyAmount,
  String? currencySymbol,
}) => MarkedPrice(  amount: amount ?? this.amount,
  displayAmount: displayAmount ?? this.displayAmount,
  currencyAmount: currencyAmount ?? this.currencyAmount,
  currencySymbol: currencySymbol ?? this.currencySymbol,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = amount;
    map['displayAmount'] = displayAmount;
    map['currencyAmount'] = currencyAmount;
    map['currencySymbol'] = currencySymbol;
    return map;
  }

}

class PropertyPoliciesAndAmmenities {
  PropertyPoliciesAndAmmenities({
      this.present, 
      this.data,});

  PropertyPoliciesAndAmmenities.fromJson(dynamic json) {
    present = json['present'];
    data = json['data'] != null ? PropertyPoliciesAndAmmenitiesData.fromJson(json['data']) : null;
  }
  bool? present;
  PropertyPoliciesAndAmmenitiesData? data;
PropertyPoliciesAndAmmenities copyWith({  bool? present,
  PropertyPoliciesAndAmmenitiesData? data,
}) => PropertyPoliciesAndAmmenities(  present: present ?? this.present,
  data: data ?? this.data,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['present'] = present;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class PropertyPoliciesAndAmmenitiesData {
  PropertyPoliciesAndAmmenitiesData({
      this.cancelPolicy, 
      this.refundPolicy, 
      this.childPolicy, 
      this.damagePolicy, 
      this.propertyRestriction, 
      this.petsAllowed, 
      this.coupleFriendly, 
      this.suitableForChildren, 
      this.bachularsAllowed, 
      this.freeWifi, 
      this.freeCancellation, 
      this.payAtHotel, 
      this.payNow, 
      this.lastUpdatedOn,});

  PropertyPoliciesAndAmmenitiesData.fromJson(dynamic json) {
    cancelPolicy = json['cancelPolicy'];
    refundPolicy = json['refundPolicy'];
    childPolicy = json['childPolicy'];
    damagePolicy = json['damagePolicy'];
    propertyRestriction = json['propertyRestriction'];
    petsAllowed = json['petsAllowed'];
    coupleFriendly = json['coupleFriendly'];
    suitableForChildren = json['suitableForChildren'];
    bachularsAllowed = json['bachularsAllowed'];
    freeWifi = json['freeWifi'];
    freeCancellation = json['freeCancellation'];
    payAtHotel = json['payAtHotel'];
    payNow = json['payNow'];
    lastUpdatedOn = json['lastUpdatedOn'];
  }
  String? cancelPolicy;
  String? refundPolicy;
  String? childPolicy;
  String? damagePolicy;
  String? propertyRestriction;
  bool? petsAllowed;
  bool? coupleFriendly;
  bool? suitableForChildren;
  bool? bachularsAllowed;
  bool? freeWifi;
  bool? freeCancellation;
  bool? payAtHotel;
  bool? payNow;
  String? lastUpdatedOn;
  PropertyPoliciesAndAmmenitiesData copyWith({  String? cancelPolicy,
  String? refundPolicy,
  String? childPolicy,
  String? damagePolicy,
  String? propertyRestriction,
  bool? petsAllowed,
  bool? coupleFriendly,
  bool? suitableForChildren,
  bool? bachularsAllowed,
  bool? freeWifi,
  bool? freeCancellation,
  bool? payAtHotel,
  bool? payNow,
  String? lastUpdatedOn,
}) => PropertyPoliciesAndAmmenitiesData(  cancelPolicy: cancelPolicy ?? this.cancelPolicy,
  refundPolicy: refundPolicy ?? this.refundPolicy,
  childPolicy: childPolicy ?? this.childPolicy,
  damagePolicy: damagePolicy ?? this.damagePolicy,
  propertyRestriction: propertyRestriction ?? this.propertyRestriction,
  petsAllowed: petsAllowed ?? this.petsAllowed,
  coupleFriendly: coupleFriendly ?? this.coupleFriendly,
  suitableForChildren: suitableForChildren ?? this.suitableForChildren,
  bachularsAllowed: bachularsAllowed ?? this.bachularsAllowed,
  freeWifi: freeWifi ?? this.freeWifi,
  freeCancellation: freeCancellation ?? this.freeCancellation,
  payAtHotel: payAtHotel ?? this.payAtHotel,
  payNow: payNow ?? this.payNow,
  lastUpdatedOn: lastUpdatedOn ?? this.lastUpdatedOn,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['cancelPolicy'] = cancelPolicy;
    map['refundPolicy'] = refundPolicy;
    map['childPolicy'] = childPolicy;
    map['damagePolicy'] = damagePolicy;
    map['propertyRestriction'] = propertyRestriction;
    map['petsAllowed'] = petsAllowed;
    map['coupleFriendly'] = coupleFriendly;
    map['suitableForChildren'] = suitableForChildren;
    map['bachularsAllowed'] = bachularsAllowed;
    map['freeWifi'] = freeWifi;
    map['freeCancellation'] = freeCancellation;
    map['payAtHotel'] = payAtHotel;
    map['payNow'] = payNow;
    map['lastUpdatedOn'] = lastUpdatedOn;
    return map;
  }

}