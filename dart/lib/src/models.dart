/// Response models for the Unemployment Rate API.

/// API Response wrapper.
class UnemploymentResponse {
  final String status;
  final dynamic error;
  final UnemploymentData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UnemploymentResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UnemploymentResponse.fromJson(Map<String, dynamic> json) => UnemploymentResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UnemploymentData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Unemployment Rate API.

class UnemploymentData {
  String? country;
  String? countryName;
  num? year;
  num? count;
  List<UnemploymentDataHistoricalItem>? historical;
  num? previousYear;
  String? changeDirection;
  num? previousRate;
  num? change1y;
  num? change5y;
  num? high5y;
  num? low5y;
  num? average5y;

  UnemploymentData({
    this.country,
    this.countryName,
    this.year,
    this.count,
    this.historical,
    this.previousYear,
    this.changeDirection,
    this.previousRate,
    this.change1y,
    this.change5y,
    this.high5y,
    this.low5y,
    this.average5y,
  });

  factory UnemploymentData.fromJson(Map<String, dynamic> json) => UnemploymentData(
      country: json['country'],
      countryName: json['countryName'],
      year: json['year'],
      count: json['count'],
      historical: (json['historical'] as List?)?.map((e) => UnemploymentDataHistoricalItem.fromJson(e)).toList(),
      previousYear: json['previousYear'],
      changeDirection: json['changeDirection'],
      previousRate: json['previousRate'],
      change1y: json['change1y'],
      change5y: json['change5y'],
      high5y: json['high5y'],
      low5y: json['low5y'],
      average5y: json['average5y'],
    );
}

class UnemploymentDataHistoricalItem {
  num? year;
  num? rate;

  UnemploymentDataHistoricalItem({
    this.year,
    this.rate,
  });

  factory UnemploymentDataHistoricalItem.fromJson(Map<String, dynamic> json) => UnemploymentDataHistoricalItem(
      year: json['year'],
      rate: json['rate'],
    );
}

class UnemploymentRequest {
  String country;
  int? year;
  bool? changes;

  UnemploymentRequest({
    required this.country,
    this.year,
    this.changes,
  });

  Map<String, dynamic> toJson() => {
      'country': country,
      if (year != null) 'year': year,
      if (changes != null) 'changes': changes,
    };
}
