import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/api_constants.dart';
import 'model/wallet.dart';


class WalletService {
  static Future<WalletModels?> fetchWallet() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('accessToken');
      final userId = prefs.getString('id');
      print('userId: $userId');

      if (token == null || userId == null) {
        print('Access token or user ID not found!');
        return null;
      }

      final url = Uri.parse(ApiConstants.getWallet(userId));

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('API Response Status: ${response.statusCode}');
      print('API Response: $response');

      if (response.statusCode == 200) {
        return walletModelsFromJson(response.body);
      } else {
        print('Failed to fetch wallet: ${response.statusCode}');
        print('Error response: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error in fetchWallet: $e');
      return null;
    }
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('id');
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('accessToken');
    return token != null;
  }
}
