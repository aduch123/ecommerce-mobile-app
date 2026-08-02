import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HomeHeader extends StatelessWidget {
  final ValueChanged<String> onSearchChanged;

  const HomeHeader({
    super.key,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // final height = (width * 0.40).clamp(130.0, 200.0);
    final radius = (width * 0.03).clamp(15.0, 32.0);

    final horizontalPadding = (width * 0.0).clamp(12.0, 24.0);
    final topPadding = (width * 0.08).clamp(36.0, 50.0);
    final bottomPadding = (width * 0.03).clamp(16.0, 30.0);

    // final titleSize = (width * 0.06).clamp(20.0, 28.0);
    final searchHeight = (width * 0.04).clamp(37.0, 43.0);

    final iconButtonSize = (width * 0.04).clamp(37.0, 43.0);
    final iconSize = (width * 0.055).clamp(18.0, 25.0);

    final hintSize = (width * 0.037).clamp(13.0, 16.0);
    final buttonSpacing = (width * 0.025).clamp(8.0, 12.0);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(radius),
          bottomRight: Radius.circular(radius),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          topPadding,
          horizontalPadding,
          bottomPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Find your products',
            //   style: TextStyle(
            //     color: Colors.white,
            //     fontSize: titleSize,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            // SizedBox(height: width * 0.04),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: searchHeight,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                    child: TextField(
                      onChanged: onSearchChanged,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: hintSize,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search products',
                        hintStyle: TextStyle(
                          color: Colors.black.withValues(alpha: 0.6),
                          fontSize: hintSize,
                          height: 1.0
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          size: iconSize,
                          color: AppColors.primaryGreen,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: width > 768 ? 20 : 17,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: buttonSpacing),
                _HeaderAction(
                  icon: Icons.notifications_none,
                  size: iconButtonSize,
                  iconSize: iconSize,
                ),
                SizedBox(width: buttonSpacing),
                _HeaderAction(
                  icon: Icons.location_on_outlined,
                  size: iconButtonSize,
                  iconSize: iconSize,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;

  const _HeaderAction({
    required this.icon,
    required this.size,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.25),
        ),
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: AppColors.primaryGreen,
      ),
    );
  }
}