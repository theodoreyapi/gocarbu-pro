class PromotionModel {
  final int id;
  final String promotableType;
  final int promotableId;
  final String title;
  final String description;
  final String? imageUrl;
  final String type;
  final double? discountPercent;
  final double? discountAmount;
  final String startsAt;
  final String endsAt;
  final bool sendPushNotification;
  final int notificationRadiusKm;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  PromotionModel({
    required this.id,
    required this.promotableType,
    required this.promotableId,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.type,
    this.discountPercent,
    this.discountAmount,
    required this.startsAt,
    required this.endsAt,
    required this.sendPushNotification,
    required this.notificationRadiusKm,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PromotionModel.fromJson(Map<String, dynamic> json) => PromotionModel(
        id: json["id_promotion"],
        promotableType: json["promotable_type"],
        promotableId: json["promotable_id"],
        title: json["title"],
        description: json["description"],
        imageUrl: json["image_url"],
        type: json["type"],
        discountPercent: json["discount_percent"] != null
            ? double.tryParse(json["discount_percent"].toString())
            : null,
        discountAmount: json["discount_amount"] != null
            ? double.tryParse(json["discount_amount"].toString())
            : null,
        startsAt: json["starts_at"],
        endsAt: json["ends_at"],
        sendPushNotification: json["send_push_notification"] == 1,
        notificationRadiusKm: json["notification_radius_km"],
        isActive: json["is_active"] == 1,
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id_promotion": id,
        "promotable_type": promotableType,
        "promotable_id": promotableId,
        "title": title,
        "description": description,
        "image_url": imageUrl,
        "type": type,
        "discount_percent": discountPercent,
        "discount_amount": discountAmount,
        "starts_at": startsAt,
        "ends_at": endsAt,
        "send_push_notification": sendPushNotification ? 1 : 0,
        "notification_radius_km": notificationRadiusKm,
        "is_active": isActive ? 1 : 0,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
