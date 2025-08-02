import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../constants/api_constants.dart';
import 'model/transaction_model.dart';

class TransactionService {
  static Future<TransactionDetails> fetchTransactions() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('id');
      String? accessToken = prefs.getString('accessToken');

      if (userId == null || accessToken == null) {
        throw Exception('User ID or Access Token not found');
      }

      final response = await http.get(
        Uri.parse(ApiConstants.getLedger(userId)), // ✅ Use centralized endpoint
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      );

      print('User ID: $userId');
      print('Response Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return TransactionDetails.fromJson(jsonData);
      } else {
        throw Exception('Failed to load transactions: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in fetchTransactions: $e');
      throw Exception('Error fetching transactions: $e');
    }
  }

  static Future<Transaction?> fetchTransactionByOrderId(String orderId) async {
    try {
      final transactionDetails = await fetchTransactions();

      final transaction = transactionDetails.data.firstWhere(
            (tx) => tx.orderId == orderId,
        orElse: () => throw Exception('Transaction not found'),
      );

      return transaction;
    } catch (e) {
      print('Error fetching transaction by orderId: $e');
      return null;
    }
  }
}
