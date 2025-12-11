import 'package:flutter/material.dart';

class TransferOptionsBottomSheet extends StatelessWidget {
  final VoidCallback onTransfers;
  final VoidCallback onRequests;
  final VoidCallback onBillPayments;
  final VoidCallback onServicePayments;

  const TransferOptionsBottomSheet({
    super.key,
    required this.onTransfers,
    required this.onRequests,
    required this.onBillPayments,
    required this.onServicePayments,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      padding: EdgeInsets.only(
        top: h * 0.02,
        left: w * 0.04,
        right: w * 0.04,
        bottom: h * 0.03,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.06)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: h * 0.006,
            width: w * 0.12,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(h * 0.01),
            ),
            margin: EdgeInsets.only(bottom: h * 0.015),
          ),
          SizedBox(height: h * 0.01),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Choose Transfer Type",
              style: TextStyle(
                fontSize: w * 0.055,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: h * 0.03),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            crossAxisSpacing: w * 0.04,
            mainAxisSpacing: h * 0.02,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildOption(
                context,
                icon: Icons.send,
                label: "Transfers",
                onTap: onTransfers,
              ),
              _buildOption(
                context,
                icon: Icons.request_quote,
                label: "Requests",
                onTap: onRequests,
              ),
              _buildOption(
                context,
                icon: Icons.receipt_long,
                label: "Bill Payments",
                onTap: onBillPayments,
              ),
              _buildOption(
                context,
                icon: Icons.miscellaneous_services,
                label: "Service Payments",
                onTap: onServicePayments,
              ),
            ],
          ),

          SizedBox(height: h * 0.02),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF5F8FF),
          borderRadius: BorderRadius.circular(w * 0.04),
          border: Border.all(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(w * 0.04),
              decoration: const BoxDecoration(
                color: Color(0xFF0080FF),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: w * 0.08,
              ),
            ),
            SizedBox(height: w * 0.03),
            Text(
              label,
              style: TextStyle(
                fontSize: w * 0.035,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}