class AppStrings {
  // App
  static const String appName = 'Street Taxi';
  
  // Common
  static const String loading = 'Yuklanmoqda...';
  static const String error = 'Xatolik yuz berdi';
  static const String retry = 'Qayta urinish';
  static const String save = 'Saqlash';
  static const String cancel = 'Bekor qilish';
  static const String next = 'Keyingi';
  static const String user = 'Foydalanuvchi';
  static const String no = 'Yo\'q';
  static const String yesCancel = 'Ha, bekor qilish';
  static const String order = 'Buyurtma';
  static const String orderDetails = 'Buyurtma tafsilotlari';
  static const String driverInfo = 'Haydovchi haqida';
  static const String orderStatus = 'Buyurtma holati';
  
  // Auth
  static const String phoneNumber = 'Telefon raqam';
  static const String enterPhone = 'Telefon raqamingizni kiriting';
  static const String sendCode = 'Kod yuborish';
  static const String verifyCode = 'Kodni tasdiqlash';
  static const String enterVerificationCode = 'SMS orqali yuborilgan kodni kiriting';
  
  // Home Screen
  static const String hello = 'Salom';
  static const String callTaxi = 'TAKSI CHAQIRISH';
  static const String lastPickup = 'Oxirgi manzil';
  static const String currentOrder = 'Joriy buyurtma';
  static const String from = 'Qayerdan';
  static const String to = 'Qayerga';
  static const String viewOrder = 'Buyurtmani ko\'rish';
  
  // Order History
  static const String orderHistory = 'Buyurtmalar tarixi';
  static const String noOrders = 'Hali buyurtmalar mavjud emas';
  static const String noOrdersDescription = 'Buyurtmalaringiz shu yerda ko\'rinadi';
  static const String orderTaxi = 'Taksi chaqirish';
  static const String taxi = 'Taksi';
  static const String price = 'Narxi';
  
  // Profile
  static const String profile = 'Profil';
  static const String accountInfo = 'Hisob ma\'lumotlari';
  static const String name = 'Ism';
  static const String email = 'Elektron pochta';
  static const String phone = 'Telefon';
  static const String editProfile = 'Profilni tahrirlash';
  
  // Order Status
  static const String searchingDriver = 'Haydovchi qidirilmoqda';
  static const String driverFound = 'Haydovchi topildi';
  static const String onTheWay = 'Yo\'lda';
  static const String arrived = 'Yetib keldi';
  static const String tripCompleted = 'Sayohat yakunlandi';
  static const String cancelOrder = 'Bekor qilish';
  static const String contactDriver = 'Haydovchi bilan bog\'lanish';
  static const String confirmCancelOrder = 'Haqiqatan ham buyurtmani bekor qilmoqchimisiz?';
  static const String errorCancelingOrder = 'Buyurtmani bekor qilishda xatolik';
  static const String orderNotFound = 'Buyurtma topilmadi';
  static const String goHome = 'Bosh sahifaga qaytish';
  
  // Order Screen
  static const String whereTo = 'Qayerga boramiz?';
  static const String currentLocation = 'Joriy manzil';
  static const String enterDestination = 'Manzilni kiriting';
  static const String selectOnMap = 'Xaritadan tanlash';
  static const String confirmOrder = 'Tasdiqlash';
  static const String carType = 'Avtomobil turi';
  static const String standard = 'Standart';
  static const String comfort = 'Komfort';
  static const String business = 'Biznes';
  static const String paymentMethod = 'To\'lov usuli';
  static const String cash = 'Naqd pul';
  static const String card = 'Karta';
  static const String newOrder = 'Yangi buyurtma';
  static const String pickupLocation = 'Olib ketish manzili';
  static const String enterPickupLocation = 'Olib ketish manzilini kiriting';
  static const String useCurrentLocation = 'Joriy manzildan foydalanish';
  static const String destination = 'Manzil';
  static const String notesOptional = 'Izoh (ixtiyoriy)';
  static const String specialInstructions = 'Haydovchiga xabar';
  static const String specialInstructionsHint = 'Haydovchiga qandaydir xabar qoldirmoqchimisiz?';
  static const String specialInstructionsInfo = 'Haydovchiga qo\'shimcha xabar yozishingiz mumkin';
  static const String priceEstimate = 'Narx hisobi';
  static const String currency = 'so\'m';
  static const String usingDefaultLocation = 'Standart manzil ishlatilmoqda';
  static const String enterPickupAndDestination = 'Iltimos, olib ketish va manzilni kiriting';
  
  // Notifications
  static const String notifications = 'Bildirishnomalar';
  static const String noNotifications = 'Bildirishnomalar mavjud emas';
  
  // Settings
  static const String settings = 'Sozlamalar';
  static const String language = 'Til';
  static const String uzbek = 'O\'zbekcha';
  static const String russian = 'Ruscha';
  static const String theme = 'Mavzu';
  static const String darkMode = 'Qorong\'u rejim';
  static const String lightMode = 'Yorqin rejim';
  static const String about = 'Dastur haqida';
  static const String version = 'Versiya';
  static const String logout = 'Chiqish';
  
  // Errors
  static const String errorOccurred = 'Xatolik yuz berdi';
  static const String noInternet = 'Internetga ulanishda xatolik';
  static const String tryAgain = 'Qayta urinish';
  
  // Date/Time
  static String formatDateTime(DateTime date) {
    return '${_getMonth(date.month)} ${date.day}, ${date.year} • ${_formatTime(date)}';
  }
  
  static String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
  
  static String _getMonth(int month) {
    const months = [
      'Yan', 'Fev', 'Mar', 'Apr', 'May', 'Iyun',
      'Iyul', 'Avg', 'Sen', 'Okt', 'Noy', 'Dek'
    ];
    return months[month - 1];
  }
}
