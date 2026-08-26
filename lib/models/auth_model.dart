class LoginResponse {
  final bool success;
  final String message;
  final LoginData? data;

  LoginResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] != null ? LoginData.fromJson(json["data"]) : null,
      );
}

class BaseResponse {
  final bool success;
  final String message;

  BaseResponse({
    required this.success,
    required this.message,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json) => BaseResponse(
        success: json["success"],
        message: json["message"],
      );
}

class LoginData {
  final Owner owner;
  final Subscription subscription;
  final String type;

  LoginData({
    required this.owner,
    required this.subscription,
    required this.type,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        owner: Owner.fromJson(json["owner"]),
        subscription: Subscription.fromJson(json["subscription"]),
        type: json["type"],
      );
}

class Owner {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String companyName;
  final String rccm;
  final String status;
  final bool isActive;
  final String? lastLoginAt;
  final String type;

  Owner({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.companyName,
    required this.rccm,
    required this.status,
    required this.isActive,
    this.lastLoginAt,
    required this.type,
  });

  factory Owner.fromJson(Map<String, dynamic> json) => Owner(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        companyName: json["company_name"],
        rccm: json["rccm"],
        status: json["status"],
        isActive: json["is_active"],
        lastLoginAt: json["last_login_at"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "company_name": companyName,
        "rccm": rccm,
        "status": status,
        "is_active": isActive,
        "last_login_at": lastLoginAt,
        "type": type,
      };
}

class Subscription {
  final bool isActive;
  final String? plan;
  final String? expiresAt;

  Subscription({
    required this.isActive,
    this.plan,
    this.expiresAt,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        isActive: json["is_active"],
        plan: json["plan"],
        expiresAt: json["expires_at"],
      );
}
