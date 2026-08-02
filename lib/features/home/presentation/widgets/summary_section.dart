import 'package:flutter/material.dart';

import '../../data/summary_assets.dart';
import 'summary_card.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width < 360 ? 12 : 16,
        vertical: 6,
      ),
      child: Row(
        children: [
          Expanded(
            child: SummaryCard(
              title: 'Cart total',
              value: '\$0.00',
              assetPath: SummaryAssets.cart,
              backgroundColor: const Color(0xFFEAF3EF),
              iconBackgroundColor: const Color(0xFFDDEBE5),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: SummaryCard(
              title: 'Products',
              value: '120+',
              assetPath: SummaryAssets.products,
              backgroundColor: const Color(0xFFFFF3DD),
              iconBackgroundColor: const Color(0xFFFFEAC0),
            ),
          ),
        ],
      ),
    );
  }
}