/// Response models for the IPO Calendar API.

/// API Response wrapper.
class IpocalendarResponse {
  final String status;
  final dynamic error;
  final IpocalendarData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  IpocalendarResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory IpocalendarResponse.fromJson(Map<String, dynamic> json) => IpocalendarResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? IpocalendarData.fromJson(json['data']) : null,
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

/// Response data for the IPO Calendar API.

class IpocalendarData {
  String? from;
  String? to;
  String? status;
  num? count;
  num? totalMatches;
  List<IpocalendarDataIposItem>? ipos;
  String? dataThrough;

  IpocalendarData({
    this.from,
    this.to,
    this.status,
    this.count,
    this.totalMatches,
    this.ipos,
    this.dataThrough,
  });

  factory IpocalendarData.fromJson(Map<String, dynamic> json) => IpocalendarData(
      from: json['from'],
      to: json['to'],
      status: json['status'],
      count: json['count'],
      totalMatches: json['totalMatches'],
      ipos: (json['ipos'] as List?)?.map((e) => IpocalendarDataIposItem.fromJson(e)).toList(),
      dataThrough: json['dataThrough'],
    );
}

class IpocalendarDataIposItem {
  String? company;
  num? cik;
  String? ticker;
  String? exchange;
  String? status;
  String? formType;
  String? firstFilingDate;
  String? latestFilingDate;
  String? effectiveDate;
  String? pricedDate;
  dynamic withdrawnDate;
  num? amendmentCount;
  dynamic priceLow;
  dynamic priceHigh;
  dynamic offerPrice;
  num? sharesOffered;
  dynamic dealSize;
  dynamic dealSizeEstimated;
  bool? isSpac;
  String? industry;
  num? sicCode;
  String? stateOfIncorporation;
  String? registrationUrl;
  String? prospectusUrl;

  IpocalendarDataIposItem({
    this.company,
    this.cik,
    this.ticker,
    this.exchange,
    this.status,
    this.formType,
    this.firstFilingDate,
    this.latestFilingDate,
    this.effectiveDate,
    this.pricedDate,
    this.withdrawnDate,
    this.amendmentCount,
    this.priceLow,
    this.priceHigh,
    this.offerPrice,
    this.sharesOffered,
    this.dealSize,
    this.dealSizeEstimated,
    this.isSpac,
    this.industry,
    this.sicCode,
    this.stateOfIncorporation,
    this.registrationUrl,
    this.prospectusUrl,
  });

  factory IpocalendarDataIposItem.fromJson(Map<String, dynamic> json) => IpocalendarDataIposItem(
      company: json['company'],
      cik: json['cik'],
      ticker: json['ticker'],
      exchange: json['exchange'],
      status: json['status'],
      formType: json['formType'],
      firstFilingDate: json['firstFilingDate'],
      latestFilingDate: json['latestFilingDate'],
      effectiveDate: json['effectiveDate'],
      pricedDate: json['pricedDate'],
      withdrawnDate: json['withdrawnDate'],
      amendmentCount: json['amendmentCount'],
      priceLow: json['priceLow'],
      priceHigh: json['priceHigh'],
      offerPrice: json['offerPrice'],
      sharesOffered: json['sharesOffered'],
      dealSize: json['dealSize'],
      dealSizeEstimated: json['dealSizeEstimated'],
      isSpac: json['isSpac'],
      industry: json['industry'],
      sicCode: json['sicCode'],
      stateOfIncorporation: json['stateOfIncorporation'],
      registrationUrl: json['registrationUrl'],
      prospectusUrl: json['prospectusUrl'],
    );
}

class IpocalendarRequest {
  String? from;
  String? to;
  String? status;
  String? company;
  String? ticker;
  int? limit;

  IpocalendarRequest({
    this.from,
    this.to,
    this.status,
    this.company,
    this.ticker,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (from != null) 'from': from,
      if (to != null) 'to': to,
      if (status != null) 'status': status,
      if (company != null) 'company': company,
      if (ticker != null) 'ticker': ticker,
      if (limit != null) 'limit': limit,
    };
}
