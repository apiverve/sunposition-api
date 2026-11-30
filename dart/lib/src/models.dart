/// Response models for the Sun Position API.

/// API Response wrapper.
class SunpositionResponse {
  final String status;
  final dynamic error;
  final SunpositionData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SunpositionResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SunpositionResponse.fromJson(Map<String, dynamic> json) => SunpositionResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SunpositionData.fromJson(json['data']) : null,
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

/// Response data for the Sun Position API.

class SunpositionData {
  String? date;
  String? time;
  String? timezone;
  String? timestampUTC;
  SunpositionDataCoordinates? coordinates;
  SunpositionDataSun? sun;
  num? equationOfTime;
  num? airMass;
  SunpositionDataClearsky? clearSky;
  num? shadowRatio;
  SunpositionDataPanelaim? panelAim;

  SunpositionData({
    this.date,
    this.time,
    this.timezone,
    this.timestampUTC,
    this.coordinates,
    this.sun,
    this.equationOfTime,
    this.airMass,
    this.clearSky,
    this.shadowRatio,
    this.panelAim,
  });

  factory SunpositionData.fromJson(Map<String, dynamic> json) => SunpositionData(
      date: json['date'],
      time: json['time'],
      timezone: json['timezone'],
      timestampUTC: json['timestampUTC'],
      coordinates: json['coordinates'] != null ? SunpositionDataCoordinates.fromJson(json['coordinates']) : null,
      sun: json['sun'] != null ? SunpositionDataSun.fromJson(json['sun']) : null,
      equationOfTime: json['equationOfTime'],
      airMass: json['airMass'],
      clearSky: json['clearSky'] != null ? SunpositionDataClearsky.fromJson(json['clearSky']) : null,
      shadowRatio: json['shadowRatio'],
      panelAim: json['panelAim'] != null ? SunpositionDataPanelaim.fromJson(json['panelAim']) : null,
    );
}

class SunpositionDataCoordinates {
  num? latitude;
  num? longitude;

  SunpositionDataCoordinates({
    this.latitude,
    this.longitude,
  });

  factory SunpositionDataCoordinates.fromJson(Map<String, dynamic> json) => SunpositionDataCoordinates(
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
}

class SunpositionDataSun {
  num? altitude;
  num? azimuth;
  num? altitudeDegrees;
  num? azimuthDegrees;
  num? compassBearing;
  bool? isDaylight;
  num? declination;
  num? rightAscension;
  num? hourAngle;
  num? distance;

  SunpositionDataSun({
    this.altitude,
    this.azimuth,
    this.altitudeDegrees,
    this.azimuthDegrees,
    this.compassBearing,
    this.isDaylight,
    this.declination,
    this.rightAscension,
    this.hourAngle,
    this.distance,
  });

  factory SunpositionDataSun.fromJson(Map<String, dynamic> json) => SunpositionDataSun(
      altitude: json['altitude'],
      azimuth: json['azimuth'],
      altitudeDegrees: json['altitudeDegrees'],
      azimuthDegrees: json['azimuthDegrees'],
      compassBearing: json['compassBearing'],
      isDaylight: json['isDaylight'],
      declination: json['declination'],
      rightAscension: json['rightAscension'],
      hourAngle: json['hourAngle'],
      distance: json['distance'],
    );
}

class SunpositionDataClearsky {
  num? directNormal;
  num? globalHorizontal;

  SunpositionDataClearsky({
    this.directNormal,
    this.globalHorizontal,
  });

  factory SunpositionDataClearsky.fromJson(Map<String, dynamic> json) => SunpositionDataClearsky(
      directNormal: json['directNormal'],
      globalHorizontal: json['globalHorizontal'],
    );
}

class SunpositionDataPanelaim {
  num? tilt;
  num? azimuth;

  SunpositionDataPanelaim({
    this.tilt,
    this.azimuth,
  });

  factory SunpositionDataPanelaim.fromJson(Map<String, dynamic> json) => SunpositionDataPanelaim(
      tilt: json['tilt'],
      azimuth: json['azimuth'],
    );
}

class SunpositionRequest {
  double lat;
  double lon;
  String? date;
  String? time;
  String? timezone;

  SunpositionRequest({
    required this.lat,
    required this.lon,
    this.date,
    this.time,
    this.timezone,
  });

  Map<String, dynamic> toJson() => {
      'lat': lat,
      'lon': lon,
      if (date != null) 'date': date,
      if (time != null) 'time': time,
      if (timezone != null) 'timezone': timezone,
    };
}
