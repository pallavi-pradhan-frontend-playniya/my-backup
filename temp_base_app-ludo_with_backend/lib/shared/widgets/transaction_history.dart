// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
//
// import '../../core/services/model/transaction_model.dart';
// import '../../core/services/transaction_service.dart';
// import '../../core/theme/app_background_colors.dart';
// import '../../core/theme/app_colors.dart';
// import '../../routes/route_names.dart';
//
// class TransactionHistoryPage extends StatefulWidget {
//   @override
//   _TransactionHistoryPageState createState() => _TransactionHistoryPageState();
// }
//
// class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
//   List<Transaction> transactions = [];
//   bool isLoading = true;
//   String errorMessage = '';
//
//   @override
//   void initState() {
//     super.initState();
//     fetchTransactions();
//   }
//
//   Future<void> fetchTransactions() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = '';
//       });
//
//       final transactionDetails = await TransactionService.fetchTransactions();
//
//       setState(() {
//         transactions = transactionDetails.data;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = e.toString();
//         isLoading = false;
//       });
//     }
//   }
//
//   // ✅ Capitalize and beautify the transactionType
//   String beautifyTransactionType(String type) {
//     return type
//         .split('_')
//         .map((word) =>
//     word.isNotEmpty ? word[0].toUpperCase() + word.substring(1).toLowerCase() : '')
//         .join(' ');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           BackgroundEffect(),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.only(top: 30, left: 15),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back_ios, color: AppColors.whiteColor),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       'Transaction_History'.tr(),
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: _buildBody(),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 30.0),
//                 child: Center(
//                   child: ShaderMask(
//                     shaderCallback: (bounds) => const LinearGradient(
//                       colors: [Colors.white, Color(0xFF418996)],
//                       begin: Alignment.centerLeft,
//                       end: Alignment.centerRight,
//                     ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
//                     blendMode: BlendMode.srcIn,
//                     child: Text(
//                       "playniya".tr(),
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1.588,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBody() {
//     if (isLoading) {
//       return Center(
//         child: CircularProgressIndicator(
//           color: AppColors.whiteColor,
//         ),
//       );
//     }
//
//     if (errorMessage.isNotEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.error_outline, color: Colors.red, size: 48),
//             SizedBox(height: 16),
//             Text(
//               errorMessage,
//               style: TextStyle(color: Colors.red, fontSize: 16),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: fetchTransactions,
//               child: Text('Retry'),
//             ),
//           ],
//         ),
//       );
//     }
//
//     if (transactions.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.receipt_long, color: Colors.grey, size: 48),
//             SizedBox(height: 16),
//             Text(
//               'No transactions found',
//               style: TextStyle(color: Colors.grey, fontSize: 16),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return RefreshIndicator(
//       onRefresh: fetchTransactions,
//       child: ListView.builder(
//         itemCount: transactions.length,
//         itemBuilder: (context, index) {
//           return _buildTransactionItem(context, transactions[index]);
//         },
//       ),
//     );
//   }
//
//   Widget _buildTransactionItem(BuildContext context, Transaction transaction) {
//     Color iconColor;
//     IconData icon;
//
//     if (transaction.status.toLowerCase() == 'success' || transaction.status.toLowerCase() == 'completed') {
//       iconColor = Colors.green;
//       icon = Icons.check;
//     } else if (transaction.status.toLowerCase() == 'failed' || transaction.status.toLowerCase() == 'rejected') {
//       iconColor = Colors.red;
//       icon = Icons.close;
//     } else {
//       iconColor = Colors.orange;
//       icon = Icons.access_time;
//     }
//
//     String formattedDate = DateFormat('dd.MM.yyyy').format(transaction.createdAt);
//     double displayAmount = transaction.amount.toDouble();
//     if (transaction.direction.toLowerCase() == 'debit') {
//       displayAmount = -displayAmount;
//     }
//
//     return GestureDetector(
//       onTap: () {
//         Navigator.pushNamed(
//           context,
//           RouteNames.TransactionDetailPage,
//           arguments: {
//             'transaction': transaction.toDetailMap(),
//             'orderId': transaction.orderId,
//           },
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.black26,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 shape: BoxShape.rectangle,
//                 border: Border.all(color: iconColor, width: 2),
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Center(
//                 child: Icon(icon, color: iconColor, size: 20),
//               ),
//             ),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     transaction.transactionType.isNotEmpty
//                         ? beautifyTransactionType(transaction.transactionType)
//                         : transaction.description,
//                     style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   SizedBox(height: 2),
//                   Text(
//                     beautifyTransactionType(transaction.description),
//                     style: TextStyle(color: Colors.white70, fontSize: 12),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   Text(
//                     formattedDate,
//                     style: TextStyle(color: Colors.white60, fontSize: 11),
//                   ),
//                 ],
//               ),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   "${displayAmount > 0 ? '+' : ''}${displayAmount.toStringAsFixed(2)} INR",
//                   style: TextStyle(
//                     color: displayAmount > 0 ? Colors.green : Colors.red,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                   decoration: BoxDecoration(
//                     color: iconColor.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Text(
//                     transaction.status.toUpperCase(),
//                     style: TextStyle(
//                       color: iconColor,
//                       fontSize: 10,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../core/services/model/transaction_model.dart';
import '../../core/services/transaction_service.dart';
import '../../core/theme/app_background_colors.dart';
import '../../core/theme/app_colors.dart';
import '../../routes/route_names.dart';

class TransactionHistoryPage extends StatefulWidget {
  @override
  _TransactionHistoryPageState createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  List<Transaction> transactions = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchTransactions();
  }

  Future<void> fetchTransactions() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      final transactionDetails = await TransactionService.fetchTransactions();

      setState(() {
        transactions = transactionDetails.data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  /// ✅ Beautify text like `eyud_feo` => `Eyud Feo`
  String beautifyTransactionType(String? type) {
    if (type == null || type.isEmpty) return '';
    return type
        .replaceAll('-', ' ')
        .split(RegExp(r'[_\s]+'))
        .map((word) =>
    word.isNotEmpty ? word[0].toUpperCase() + word.substring(1).toLowerCase() : '')
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundEffect(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(top: 30, left: 15),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: AppColors.whiteColor),
                      onPressed: () => Navigator.pop(context),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Transaction_History'.tr(),
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _buildBody(),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: Center(
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.white, Color(0xFF418996)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
                    blendMode: BlendMode.srcIn,
                    child: Text(
                      "playniya".tr(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.588,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: AppColors.whiteColor,
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 48),
            SizedBox(height: 16),
            Text(
              errorMessage,
              style: TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: fetchTransactions,
              child: Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (transactions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, color: Colors.grey, size: 48),
            SizedBox(height: 16),
            Text(
              'No transactions found',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: fetchTransactions,
      child: ListView.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          return _buildTransactionItem(context, transactions[index]);
        },
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context, Transaction transaction) {
    Color iconColor;
    IconData icon;

    if (transaction.status.toLowerCase() == 'success' || transaction.status.toLowerCase() == 'completed') {
      iconColor = Colors.green;
      icon = Icons.check;
    } else if (transaction.status.toLowerCase() == 'failed' || transaction.status.toLowerCase() == 'rejected') {
      iconColor = Colors.red;
      icon = Icons.close;
    } else {
      iconColor = Colors.orange;
      icon = Icons.access_time;
    }

    String formattedDate = DateFormat('dd.MM.yyyy').format(transaction.createdAt);
    double displayAmount = transaction.amount.toDouble();
    if (transaction.direction.toLowerCase() == 'debit') {
      displayAmount = -displayAmount;
    }

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteNames.TransactionDetailPage,
          arguments: {
            'transaction': transaction.toDetailMap(),
            'orderId': transaction.orderId,
          },
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                border: Border.all(color: iconColor, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.transactionType.isNotEmpty
                        ? beautifyTransactionType(transaction.transactionType)
                        : beautifyTransactionType(transaction.description),
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2),
                  Text(
                    beautifyTransactionType(transaction.description),
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    formattedDate,
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "${displayAmount > 0 ? '+' : ''}${displayAmount.toStringAsFixed(2)} INR",
                  style: TextStyle(
                    color: displayAmount > 0 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    transaction.status.toUpperCase(),
                    style: TextStyle(
                      color: iconColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
