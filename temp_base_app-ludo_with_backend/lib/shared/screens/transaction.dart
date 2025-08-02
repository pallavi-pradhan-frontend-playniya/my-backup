import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_background_colors.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/screen_util.dart';





class ScreenUtil {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;

  static late double blockWidth;
  static late double blockHeight;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;

    blockWidth = screenWidth / 100;
    blockHeight = screenHeight / 100;
  }

  static double responsive(double size) {
    // Adjust based on width as default
    return blockWidth * (size / 3.6);
  }

  static double font(double size) {
    return blockWidth * (size / 3.6);
  }
}


class TransactionDetailPage extends StatelessWidget {
  final Map<String, dynamic> transaction;

  const TransactionDetailPage({Key? key, required this.transaction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);

    final String status = transaction['status'] ?? 'pending';
    final String transactionId = transaction['transactionId'] ?? 'N/A';
    final String orderId = transaction['orderId'] ?? 'N/A';

    final String transactionTypeRaw = transaction['transactionType'] ?? 'unknown';
    final String transactionType = _formatTransactionType(transactionTypeRaw);

    final String descriptionTypeRaw = transaction['description'] ?? 'No description';
    final String descriptionType = _formatTransactionType(descriptionTypeRaw);

    final int amount = transaction['amount'] ?? 0;
    final String direction = transaction['direction'] ?? 'credit';
    final String createdAt = transaction['createdAt'] ?? '';

    String formattedDate = '';
    if (createdAt.isNotEmpty) {
      try {
        DateTime dateTime = DateTime.parse(createdAt).toLocal();
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
      } catch (e) {
        formattedDate = 'Invalid date';
      }
    }

    double displayAmount = amount.toDouble();
    Color amountColor = Colors.green;
    String amountPrefix = '+';

    if (direction.toLowerCase() == 'debit') {
      displayAmount = -displayAmount;
      amountColor = Colors.red;
      amountPrefix = '';
    }

    final Color statusColor = status.toLowerCase() == 'success' || status.toLowerCase() == 'completed'
        ? Colors.green
        : status.toLowerCase() == 'failed' || status.toLowerCase() == 'rejected'
        ? Colors.red
        : Colors.orange;

    return Scaffold(
      body: Stack(
        children: [
          BackgroundEffect(),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(ScreenUtil.responsive(16)),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios, color: AppColors.whiteColor, size: ScreenUtil.responsive(18)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      SizedBox(width: ScreenUtil.responsive(8)),
                      Text(
                        "transaction_details".tr(),
                        style: TextStyle(
                          fontSize: ScreenUtil.font(20),
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil.responsive(24)),
                  Container(
                    padding: EdgeInsets.all(ScreenUtil.responsive(16)),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(transactionType,
                                      style: TextStyle(
                                          fontSize: ScreenUtil.font(16),
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white)),
                                  SizedBox(height: ScreenUtil.responsive(4)),
                                  Text(descriptionType,
                                      style: TextStyle(
                                          fontSize: ScreenUtil.font(12),
                                          color: Colors.white70,
                                          fontWeight: FontWeight.w400)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "$amountPrefix${displayAmount.toStringAsFixed(2)} INR",
                                  style: TextStyle(
                                      fontSize: ScreenUtil.font(16),
                                      fontWeight: FontWeight.w600,
                                      color: amountColor),
                                ),
                                SizedBox(height: ScreenUtil.responsive(4)),
                                Text(formattedDate,
                                    style: TextStyle(
                                        fontSize: ScreenUtil.font(12),
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white60)),
                              ],
                            ),
                          ],
                        ),
                        Divider(height: ScreenUtil.responsive(28), color: Colors.white24),
                        _buildDetailRow(icon: Icons.info_outline, label: "Status", value: status.toUpperCase(), valueColor: statusColor),
                        SizedBox(height: ScreenUtil.responsive(16)),
                        _buildDetailRow(icon: Icons.receipt_long, label: "transaction_id".tr(), value: transactionId, isCopyable: true),
                        SizedBox(height: ScreenUtil.responsive(16)),
                        _buildDetailRow(icon: Icons.shopping_bag_outlined, label: "Order ID", value: orderId, isCopyable: true),
                        SizedBox(height: ScreenUtil.responsive(16)),
                        _buildDetailRow(icon: Icons.category_outlined, label: "Type", value: direction.toUpperCase()),
                        SizedBox(height: ScreenUtil.responsive(20)),
                        Wrap(
                          spacing: ScreenUtil.responsive(12),
                          runSpacing: ScreenUtil.responsive(12),
                          alignment: WrapAlignment.center,
                          children: [
                            ActionButton(icon: Icons.share_outlined, label: "share_receipt".tr(), onTap: () => _shareTransaction(context, transaction)),
                            ActionButton(icon: Icons.download_outlined, label: "Download", onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Download feature coming soon')));
                            }),
                            ActionButton(icon: Icons.support_agent_outlined, label: "Support", onTap: () => _contactSupport(context)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ScreenUtil.responsive(20)),
                  GestureDetector(
                    onTap: () => _contactSupport(context),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil.responsive(16), vertical: ScreenUtil.responsive(14)),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("contact_support_team".tr(),
                              style: TextStyle(
                                  fontSize: ScreenUtil.font(14),
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white)),
                          Icon(Icons.arrow_forward_ios,
                              color: Colors.white70, size: ScreenUtil.responsive(14)),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(bottom: ScreenUtil.responsive(24)),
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
                            fontSize: ScreenUtil.font(16),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTransactionType(String input) {
    return input.trim().toLowerCase().split('_').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ');
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
    bool isCopyable = false,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: ScreenUtil.responsive(18)),
        SizedBox(width: ScreenUtil.responsive(10)),
        Text(label, style: TextStyle(fontSize: ScreenUtil.font(10), color: Colors.white70)),
        const Spacer(),
        GestureDetector(
          onTap: isCopyable ? () => Clipboard.setData(ClipboardData(text: value)) : null,
          child: Row(
            children: [
              Text(value,
                  style: TextStyle(
                      color: valueColor ?? Colors.white,
                      fontSize: ScreenUtil.font(10),
                      fontWeight: FontWeight.w300)),
              if (isCopyable) ...[
                SizedBox(width: ScreenUtil.responsive(5)),
                Icon(Icons.copy, color: Colors.white60, size: ScreenUtil.responsive(14)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  void _shareTransaction(BuildContext context, Map<String, dynamic> transaction) {
    final String shareText = '''
Transaction Details:
Transaction ID: ${transaction['transactionId']}
Order ID: ${transaction['orderId']}
Amount: ${transaction['amount']} INR
Status: ${transaction['status']}
Type: ${transaction['transactionType']}
''';
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share functionality - implement with share_plus package')),
    );
  }

  void _contactSupport(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: const Text('Support contact feature - implement based on your requirements'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ActionButton({Key? key, required this.icon, required this.label, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtil.responsive(12), vertical: ScreenUtil.responsive(8)),
        decoration: BoxDecoration(
          color: Colors.black38,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white70, size: ScreenUtil.responsive(18)),
            SizedBox(width: ScreenUtil.responsive(6)),
            Text(label, style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w400, fontSize: ScreenUtil.font(12))),
          ],
        ),
      ),
    );
  }
}
