class EndPoints {
  // ملاحظة: إذا كنت تستخدم المحاكي (Emulator) للأندرويد، استبدل localhost بـ 10.0.2.2
  static const String baseUrl = "https://apartment-go-production.up.railway.app/api";
  
  // Auth Routes
  
  static const String sendOtp = "/auth/send-sotp";
  static const String register = "/auth/register";
  static const String login = "/auth/login";
  static const String logout = "/auth/logout";
  static const String profile = "/profile";

  // === Home Feature Routes (NEW) ===
  static const String banners = "/banners";           // نقطة نهاية لجلب البنرات
  static const String governorates = "/governorates"; // نقطة نهاية لجلب المحافظات
  static const String amenities = "/amenities";       // نقطة نهاية لجلب المرافق

  // Apartments Routes
  static const String apartments = "/apartments";
  static const String myApartments = "/my-apartments";
  
  // Bookings Routes
  static const String bookings = "/bookings";
  static const String ownerBookings = "/owner-bookings";
  
  // Reviews Routes
  static const String reviews = "/reviews";
  
  // Favorites Routes
  static const String favorites = "/favorites";
  static const String toggleFavorite = "/favorites/toggle";
  static const String checkFavorite = "/favorites/check/"; 
  
  // Messages Routes
  static const String conversations = "/conversations";
  static const String messages = "/messages";
  static const String sendMessage = "/messages/send";
  
  // Notifications Routes
  static const String notifications = "/notifications";
  static const String unreadCount = "/notifications/unread-count";
  static const String readAllNotifications = "/notifications/read-all";

  // Keys used in body or headers
  static const String token = "token";
  static const String message = "message";
  static const String errors = "errors";
  static const String id = "id";
  static const String authorization = "Authorization";
  static const String bearer = "Bearer";
  static const String accept = "Accept";
  static const String contentType = "Content-Type";
  static const String applicationJson = "application/json";
}

class ApiKeys {
  static const String status = "status";
  static const String errorMessage = "message";
  static const String errors = "errors";
  static const String token = "token";
  static const String user = "user";
  
  // User Keys
  static const String id = "id";
  static const String phone = "phone";
  static const String firstName = "first_name";
  static const String lastName = "last_name";
  static const String userType = "user_type";
  static const String birthDate = "birth_date";
  static const String profileImage = "profile_image";
  static const String idImage = "id_image";
  static const String otp = "otp";
  static const String fcmToken = "fcm_token";

  // Apartment Keys
  static const String title = "title";
  static const String description = "description";
  static const String governorate = "governorate";
  static const String city = "city";
  static const String address = "address";
  static const String pricePerNight = "price_per_night";
  static const String bedrooms = "bedrooms";
  static const String bathrooms = "bathrooms";
  static const String area = "area";
  static const String maxGuests = "max_guests";
  static const String amenities = "amenities[]"; 
  static const String images = "images[]";
  static const String statusApartment = "status";
  static const String minPrice = "min_price";
  static const String search = "search";
  static const String apartmentId = "apartment_id";

  // Booking & Review Keys
  static const String checkInDate = "check_in_date";
  static const String checkOutDate = "check_out_date";
  static const String paymentMethod = "payment_method";
  static const String rating = "rating";
  static const String comment = "comment";
  static const String bookingId = "booking_id";
  
  // Message Keys
  static const String receiverId = "receiver_id";
  static const String messageContent = "message";
}
