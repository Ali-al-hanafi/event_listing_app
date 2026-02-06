import 'package:flutter/material.dart';

class PricingTile extends StatelessWidget {
  const PricingTile({
    super.key,
    this.title = "Standard Ticket",
    this.description = "Access to all sessions and workshops",
    this.price = 99.99,
  });

  final String title;
  final String description;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 2,
            spreadRadius: 2,
            offset: Offset(1, 1),
          ),
          BoxShadow(
            color: Colors.white,
            blurRadius: 2,
            spreadRadius: 2,
            offset: Offset(-1, -1),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          Text(
            "\$${price.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
