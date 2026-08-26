class SubscriptionPlansResponse {
  final bool success;
  final SubscriptionPlansData data;

  SubscriptionPlansResponse({
    required this.success,
    required this.data,
  });

  factory SubscriptionPlansResponse.fromJson(Map<String, dynamic> json) => SubscriptionPlansResponse(
    success: json["success"],
    data: SubscriptionPlansData.fromJson(json["data"]),
  );
}

class SubscriptionPlansData {
  final List<SubscriptionPlan> stations;
  final List<SubscriptionPlan> garages;

  SubscriptionPlansData({
    required this.stations,
    required this.garages,
  });

  factory SubscriptionPlansData.fromJson(Map<String, dynamic> json) => SubscriptionPlansData(
    stations: List<SubscriptionPlan>.from(json["stations"].map((x) => SubscriptionPlan.fromJson(x))),
    garages: List<SubscriptionPlan>.from(json["garages"].map((x) => SubscriptionPlan.fromJson(x))),
  );
}

class SubscriptionPlan {
  final String plan;
  final String label;
  final String target;
  final Map<String, int>? prices;
  final String currency;
  final List<String> features;

  SubscriptionPlan({
    required this.plan,
    required this.label,
    required this.target,
    this.prices,
    required this.currency,
    required this.features,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) => SubscriptionPlan(
    plan: json["plan"],
    label: json["label"],
    target: json["target"],
    prices: json["prices"] != null ? Map<String, int>.from(json["prices"]) : null,
    currency: json["currency"],
    features: List<String>.from(json["features"].map((x) => x)),
  );
}
