class BaseConfig {
  static const String baseUrl = 'http://192.168.1.7:5002';

  static const String token ='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2ODM4MDY4YjFiNTk3ZGQzMzRhNDg1ODAiLCJkZXZpY2VJZCI6ImFiY2RlIiwiaWF0IjoxNzQ4NTAyNDY0LCJleHAiOjE3NDg3NjE2NjR9.MESok2KFKDf_rkZfQCvj48KCGxesER8xp7qxJCEzVro';

  static const String addAadhar = '/kyc/sendAadharOTP';
  static const String verifyAadhar='/kyc/verifyAadharOTP';

///done
  static const String sendEmail = '/kyc/send-email';
  static const String verifyEmail ="/kyc/verify-email";

  static const String addPan ="/kyc/sendPanOTP";
  static const String verifyPan = '/kyc/verifyPanOTP';

}
