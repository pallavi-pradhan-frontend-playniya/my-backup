class ApiConstants {
  static const String baseUrlAuth     = "http://192.168.1.201:5000";
  static const String baseUrlUser     = "http://192.168.1.201:5003";
  static const String baseUrlLocal    = "http://192.168.1.201:5003";
  static const String baseUrlWallet   = "http://192.168.1.202:8000";
  static const String baseUrlLedger   = "http://192.168.1.202:8000";
  static const String baseUrlTournament = "http://192.168.1.201:2567";


  static String get sendOtp      => "$baseUrlAuth/v1/auth/send-otp";
  static String get verifyOtp    => "$baseUrlAuth/v1/auth/verify-otp";
  static String get version      => "$baseUrlAuth/v1/home/version";
  static String get saveInterests => "$baseUrlUser/user/saveInterests";
  static String get getHomeData   => "$baseUrlLocal/home/getalldata";
  static String getMatchOptions(String gameId) =>
      "$baseUrlLocal/home/matchOptions?gameId=$gameId";
  static String getWallet(String userId) => "$baseUrlWallet/api/wallet/$userId";
  static String getLedger(String userId) => "$baseUrlLedger/api/ledger/$userId";
  static String get registerTournament => "$baseUrlTournament/Tournaments/register";
}
