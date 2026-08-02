import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String assetPath;
  final Color backgroundColor;
  final Color iconBackgroundColor;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.assetPath,
    required this.backgroundColor,
    required this.iconBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    final cardHeight = width < 360 ? 68.0 : 74.0;
    final iconContainerSize = width < 360 ? 34.0 : 38.0;

    return Container(
      height: cardHeight,
      padding: EdgeInsets.symmetric(
        horizontal: width < 360 ? 10 : 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [

          Container(
            width: iconContainerSize,
            height: iconContainerSize,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: SvgPicture.asset(
                assetPath,
                width: iconContainerSize * 0.5,
                height: iconContainerSize * 0.5,
              ),
            ),
          ),

          SizedBox(
            width: width < 360 ? 7 : 9,
          ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: width < 360 ? 10 : 11,
                    color: const Color(0xFF68716C),
                  ),
                ),

                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: width < 360 ? 15 : 17,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF123D31),
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.chevron_right,
            size: width < 360 ? 18 : 20,
            color: const Color(0xFF75807A),
          ),
        ],
      ),
    );
  }
}