import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gocarbupro/constants/api_url.dart';
import 'package:gocarbupro/models/subscription_plan_model.dart';

class SubscriptionService {
  static Future<SubscriptionPlansResponse?> getPlans() async {
    try {
      final response = await http.get(Uri.parse(ApiUrls.getPlanSubscription));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return SubscriptionPlansResponse.fromJson(decoded);
      }
      return null;
    } catch (e) {
      print("Error fetching subscription plans: $e");
      return null;
    }
  }
}
