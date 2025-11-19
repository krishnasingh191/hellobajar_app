class ApiConstants {
  static const String baseUrl = 'https://hellobajar.com/api';

  // Auth
  static const String register = '/register/';
  static const String verifyOtp = '/verify-otp/';
  static const String login = '/login/';
  static const String forgotPassword = '/forget-password/';
  static const String verifyResetOtp = '/forget-password/verify-otp/';
  static const String resendOtp = '/resend-otp/';
  static const String resetPassword = '/reset-password/';

  // Home & Products (public)
  static const String home = '/home/';
  static const String newArrivals = '/new-arrivals/';
  static const String allCollections = '/all-collections/';
  static const String searchProducts = '/search-products/';
  static String productDetail(int id) => '/product/$id';
  static String categoryProducts(int id) => '/category/$id/products/';

  // Cart (auth)
  static const String cart = '/cart/';
  static const String cartAdd = '/cart-add/';
  static const String cartUpdate = '/cart-update/';
  static const String cartRemove = '/cart-remove/';

  // Profile & Orders (auth)
  static const String profile = '/customer-profile/';
  static const String editProfile = '/edit-profile/';
  static const String orders = '/customer-orders/';
  static String orderDetail(int id) => '/customer-order/$id';
  static const String changePassword = '/change-password/';

  // Vendors (public)
  static const String vendors = '/vendors/';
}