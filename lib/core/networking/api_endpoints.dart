class ApiEndpoints {
  // static const String baseUrl = 'http://127.0.0.1:8000/api/v1/';
  static const String baseUrl = 'https://pollostore.com/api/v1/';
  static const String categories = 'categories';
  static String subCategory(int id) => 'categories/$id/sub-categories';
  static String topLevelCategory = 'categories/top-level';
  static const String login = 'login';
  static const String signUp = 'register';
  static String subAds(int id) => 'ads?category_id=$id';
  static const String sendOtp = 'forgot-password/send-otp';
  static String getProducts(int id) => 'products?sub_category=$id';
  static const String addToFav = 'wishlists/store';
  static String removeFromFav(int id) => 'wishlists/destroy/$id';
  static const String getFavProducts = 'wishlists/list';
}
