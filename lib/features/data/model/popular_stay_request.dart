class PopularStayRequestBody {
  final int limit;
  final String entityType;
  final String country;
  final String state;
  final String city;
  final String currency;

  PopularStayRequestBody({
    this.limit = 10,
    this.entityType = 'Any',
    this.country = 'India',
    this.state = 'Karnataka',
    this.city = 'Bengaluru',
    this.currency = 'INR',
  });

  Map<String, dynamic> toJson() {
    return {
      "action": "popularStay",
      "popularStay": {
        "limit": limit,
        "entityType": entityType,
        "filter": {
          "searchType": "byCity",
          "searchTypeInfo": {
            "country": country,
            "state": state,
            "city": city,
          }
        },
        "currency": currency,
      }
    };
  }
}