class ApiUrls {
  ApiUrls._();

  // Change base URL
  static const bool change = false;

  // Base URL
  static const baseUrlProd = "http://candidat.aptiotalent.com/api/v1/gocarbu/pro";
  static const baseUrlTest = "https://gocarbu.afrolia-ci.com/api/v1/gocarbu/pro";

  // Pour obtenir la bonne base URL
  static String get baseUrl => change ? baseUrlProd : baseUrlTest;

  // base des api
  static String get auth => "$baseUrl/auth";
  static String get subscription => "$baseUrl/subscription";
  static String get stations => "$subscription/stations";
  static String get garages => "$subscription/garages";
  static String get states => "$subscription/stats";

  // Authentification
  static String get postLogin => "$auth/login";
  static String get postForgotPassword => "$auth/forgot-password";
  static String get postVerifyOtp => "$auth/verify-otp";
  static String get postResetPassword => "$auth/reset-password";

  // Stations
  static String getListStation(int idOwner) => "$stations?idOwner=$idOwner";
  static String getDetailStation(int idOwner, int idStation) => "$stations/$idStation?idOwner=$idOwner";
  static String putUpdateStation(int idOwner, int idStation) => "$stations/$idStation?idOwner=$idOwner";
  static String putUpdatePhotoStation(int idOwner, int idStation) => "$stations/$idStation/photos?idOwner=$idOwner";
  static String putUpdateServicesStation(int idOwner, int idStation) => "$stations/$idStation/services?idOwner=$idOwner";
  static String putUpdateHoursStation(int idOwner, int idStation) => "$stations/$idStation/hours?idOwner=$idOwner";
  static String getPricesStation(int idOwner, int idStation) => "$stations/$idStation/prices?idOwner=$idOwner";
  static String putUpdatePricesStation(int idOwner, int idStation, String fuelType) => "$stations/$idStation/prices/$fuelType?idOwner=$idOwner";
  static String putUpdateAllPricesStation(int idOwner, int idStation) => "$stations/$idStation/prices?idOwner=$idOwner";
  static String getHistoryPricesStation(int idOwner, int idStation) => "$stations/$idStation/prices/history?idOwner=$idOwner";
  static String getListPromotionStation(int idOwner, int idStation) => "$stations/$idStation/promotions?idOwner=$idOwner";
  static String postCreatePromotionStation(int idOwner, int idStation) => "$stations/$idStation/promotions?idOwner=$idOwner";
  static String putUpdatePromotionStation(int idOwner, int idStation, int idPromotion) => "$stations/$idStation/promotions/$idPromotion?idOwner=$idOwner";
  static String deletePromotionStation(int idOwner, int idStation, int idPromotion) => "$stations/$idStation/promotions/$idPromotion?idOwner=$idOwner";
  static String patchTogglePromotionStation(int idStationOwner, int idStation, int idPromotion) => "$stations/$idStation/promotions/$idPromotion?id_station_owner=$idStationOwner";

  // Garages
  static String getListGarage(int idOwner) => "$garages?idOwner=$idOwner";
  static String getDetailGarage(int idOwner, int idGarage) => "$garages/$idGarage?idOwner=$idOwner";
  static String putUpdateGarage(int idOwner, int idGarage) => "$garages/$idGarage?idOwner=$idOwner";
  static String putUpdatePhotoGarage(int idOwner, int idGarage) => "$garages/$idGarage/photos?idOwner=$idOwner";
  static String putUpdateServicesGarage(int idOwner, int idGarage) => "$garages/$idGarage/services?idOwner=$idOwner";
  static String putUpdateHoursGarage(int idOwner, int idGarage) => "$garages/$idGarage/hours?idOwner=$idOwner";
  static String getListPromotionGarage(int idOwner, int idGarage) => "$garages/$idGarage/promotions?idOwner=$idOwner";
  static String postCreatePromotionGarage(int idOwner, int idGarage) => "$garages/$idGarage/promotions?idOwner=$idOwner";
  static String putUpdatePromotionGarage(int idOwner, int idGarage, int idPromotion) => "$garages/$idGarage/promotions/$idPromotion?idOwner=$idOwner";
  static String deletePromotionGarage(int idOwner, int idGarage, int idPromotion) => "$garages/$idGarage/promotions/$idPromotion?idOwner=$idOwner";
  static String patchTogglePromotionGarage(int idGarageOwner, int idGarage, int idPromotion) => "$garages/$idGarage/promotions/$idPromotion?id_gara_owner=$idGarageOwner";

  // profile
  static String getProfile(int idUser) => "$subscription/profile/$idUser";
  static String get putUpdateProfile => "$subscription/profile";
  static String get postUpdateProfileAvatar => "$subscription/profile/avatar";
  static String get postAddFcmToken => "$subscription/fcm-token";
  static String deleteAccountProfile(int idUser) => "$subscription/account/$idUser";
  static String getFirstSubscriptionProfile(int idUser) => "$subscription/subscription/$idUser";

  // states
  static String getDashboardStationStats(int idOwner) => "$states/overview?id_station_owner=$idOwner";
  static String getDashboardGarageStats(int idOwner) => "$states/overview?id_gara_owner=$idOwner";
  static String getStationStats(int idOwner, int idStation) => "$states/stations/$idStation?idOwner=$idOwner";
  static String getGarageStats(int idOwner, int idGarage) => "$states/garages/$idGarage?idOwner=$idOwner";
  static String getAdvancedGarageStats(int idOwner, String period) => "$states/advanced?id_garage_owner=$idOwner&period=$period";
  static String getAdvancedStationStats(int idOwner, String period) => "$states/advanced?id_station_owner=$idOwner&period=$period";
  static String getReviewStationStats(int idOwner, int status, int limit, int page) => "$states/reviews?id_station_owner=$idOwner&approved=$status&limit=$limit&page=$page";
  static String getReviewGarageStats(int idOwner, int status, int limit, int page) => "$states/reviews?id_garage_owner=$idOwner&approved=$status&limit=$limit&page=$page";

  // subscription
  static String get getPlanSubscription => "$subscription/subscription/plans";
  static String get postInitiateSubscription => "$subscription/subscription/initiate";
  static String get postCancelSubscription => "$subscription/subscription/cancel";
  static String getCurrentSubscription(String user, int idUser) => "$subscription/subscription/current?$user=$idUser";
  static String getHistorySubscriptionPayment(String user, int idUser, int limit, int page) => "$subscription/subscription/history?$user=$idUser&limit=$limit&page=$page";
}