// models/transaction_model.dart
class TransactionDetails {
  int statusCode;
  bool success;
  String message;
  List<Transaction> data;

  TransactionDetails({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.data,
  });

  factory TransactionDetails.fromJson(Map<String, dynamic> json) => TransactionDetails(
    statusCode: json["statusCode"],
    success: json["success"],
    message: json["message"],
    data: List<Transaction>.from(json["data"].map((x) => Transaction.fromJson(x))),
  );
}

class Transaction {
  String id;
  String userId;
  String orderId;
  String transactionId;
  String transactionType;
  int holdAmount;
  String direction;
  int amount;
  String description;
  String status;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  Transaction({
    required this.id,
    required this.userId,
    required this.orderId,
    required this.transactionId,
    required this.transactionType,
    required this.holdAmount,
    required this.direction,
    required this.amount,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    id: json["_id"],
    userId: json["userId"],
    orderId: json["orderId"],
    transactionId: json["transactionId"],
    transactionType: json["transactionType"],
    holdAmount: json["holdAmount"],
    direction: json["direction"],
    amount: json["amount"],
    description: json["description"],
    status: json["status"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  // Convert Transaction to Map for easy passing to detail page
  Map<String, dynamic> toDetailMap() {
    return {
      'id': id,
      'orderId': orderId,
      'transactionId': transactionId,
      'transactionType': transactionType,
      'amount': amount,
      'description': description,
      'status': status,
      'direction': direction,
      'holdAmount': holdAmount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}