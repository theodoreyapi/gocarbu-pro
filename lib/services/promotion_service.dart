import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gocarbupro/constants/api_url.dart';
import 'package:gocarbupro/models/promotion_model.dart';

class PromotionService {
  static Future<List<PromotionModel>> getPromotions(
      int idOwner, int idStation) async {
    try {
      final response = await http.get(
        Uri.parse(ApiUrls.getListStation(idOwner).replaceAll(
            "stations?idOwner=$idOwner", "stations/$idStation/promotions?idOwner=$idOwner")),
      );

      // Note: The ApiUrls.getListPromotionStation exists but I need to make sure I use the right one.
      // Looking at the grep result: static String getListPromotionStation(int idOwner, int idStation) => "$stations/$idStation/promotions?idOwner=$idOwner";
      
      final res = await http.get(
        Uri.parse(ApiUrls.getListPromotionStation(idOwner, idStation)),
      );

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        if (decoded['success'] == true) {
          final List data = decoded['data'];
          return data.map((e) => PromotionModel.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      print("Error fetching promotions: $e");
      return [];
    }
  }

  static Future<Map<String, dynamic>> createPromotion({
    required int idOwner,
    required int idStation,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.postCreatePromotionStation(idOwner, idStation)),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return {
          'success': true,
          'message': decoded['message'] ?? 'Promotion créée.',
          'data': decoded['data']
        };
      } else if (response.statusCode == 403) {
        return {
          'success': false,
          'message': decoded['message'] ?? 'Plan Pro/Premium requis.',
          'upgrade': decoded['upgrade'] ?? false
        };
      }

      return {
        'success': false,
        'message': decoded['message'] ?? 'Une erreur est survenue.'
      };
    } catch (e) {
      return {
        'success': false,
        'message': "Erreur : ${e.toString()}",
      };
    }
  }

  static Future<Map<String, dynamic>> updatePromotion({
    required int idOwner,
    required int idStation,
    required int idPromotion,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await http.put(
        Uri.parse(ApiUrls.putUpdatePromotionStation(idOwner, idStation, idPromotion)),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': decoded['message'] ?? 'Promotion mise à jour.',
          'data': decoded['data']
        };
      } else if (response.statusCode == 403) {
        return {
          'success': false,
          'message': decoded['message'] ?? 'Plan Pro/Premium requis.',
          'upgrade': decoded['upgrade'] ?? false
        };
      }

      return {
        'success': false,
        'message': decoded['message'] ?? 'Une erreur est survenue.'
      };
    } catch (e) {
      return {
        'success': false,
        'message': "Erreur : ${e.toString()}",
      };
    }
  }

  static Future<Map<String, dynamic>> deletePromotion({
    required int idOwner,
    required int idStation,
    required int idPromotion,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse(ApiUrls.deletePromotionStation(idOwner, idStation, idPromotion)),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': decoded['message'] ?? 'Promotion supprimée.'
        };
      }

      return {
        'success': false,
        'message': decoded['message'] ?? 'Une erreur est survenue.'
      };
    } catch (e) {
      return {
        'success': false,
        'message': "Erreur : ${e.toString()}",
      };
    }
  }

  static Future<Map<String, dynamic>> togglePromotion({
    required int idOwner,
    required int idStation,
    required int idPromotion,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse(ApiUrls.patchTogglePromotionStation(idOwner, idStation, idPromotion)),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': decoded['message'] ?? 'Statut mis à jour.',
          'data': decoded['data']
        };
      }

      return {
        'success': false,
        'message': decoded['message'] ?? 'Une erreur est survenue.'
      };
    } catch (e) {
      return {
        'success': false,
        'message': "Erreur : ${e.toString()}",
      };
    }
  }
}
