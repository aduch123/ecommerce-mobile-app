import 'package:flutter/material.dart';

import '../../data/promo_assets.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    final bannerHeight = (screenWidth * 0.48)
        .clamp(170.0, 260.0);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 5,
        vertical: 8,
      ),
      child: Container(
        width: double.infinity,
        height: bannerHeight,
        decoration: BoxDecoration(
          color: const Color(0xFF003D32),
          borderRadius: BorderRadius.circular(22),
        ),
        clipBehavior: Clip.antiAlias,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;


            // Responsive dimensions
            final textWidth = (width * 0.46)
                .clamp(145.0, 230.0);

            final imageWidth = (height * 1.35)
                .clamp(150.0, 260.0);

            final titleSize = (height * 0)
                .clamp(18.0, 30.0);

            final subtitleSize = (height * 0.07)
                .clamp(11.0, 15.0);


            return Stack(
              children: [

                // Product image
                Positioned(
                  right: width > 480 ? -width * 0.03 : -width * 0.08,
                  top: -height * 0.04,
                  bottom: -height * 0.04,
                  child: Image.asset(
                    PromoAssets.promo,
                    width: imageWidth,
                    fit: BoxFit.contain,
                  ),
                ),


                // Text content
                Positioned(
                  left: width * 0.06,
                  top: height * 0.08,
                  bottom: height * 0.08,
                  child: SizedBox(
                    width: textWidth,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [

                        // Badge
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.025,
                            vertical: height * 0.018,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B5B48),
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Limited offer',
                            style: TextStyle(
                              color:
                                  const Color(0xFFD8F35C),
                              fontSize: subtitleSize,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ),


                        SizedBox(
                          height: height * 0.045,
                        ),


                        Text(
                          'New arrivals',
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: titleSize,
                            fontWeight:
                                FontWeight.w700,
                            height: 0.95,
                          ),
                        ),


                        Text(
                          'just dropped',
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: TextStyle(
                            color:
                                const Color(0xFF8BE85C),
                            fontSize: titleSize,
                            fontWeight:
                                FontWeight.w700,
                            height: 0.95,
                          ),
                        ),


                        SizedBox(
                          height: height * 0.035,
                        ),


                        Text(
                          'Check out the latest\ntrending products',
                          maxLines: 2,
                          style: TextStyle(
                            color: Colors.white
                                .withValues(alpha: 0.9),
                            fontSize: subtitleSize,
                            height: 1.25,
                          ),
                        ),

                      ],
                    ),
                  ),
                ),


                // Arrow button
                Positioned(
                  right: width * 0.05,
                  bottom: height * 0.10,
                  child: Container(
                    width: (height * 0.22)
                        .clamp(34.0, 46.0),
                    height: (height * 0.22)
                        .clamp(34.0, 46.0),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward,
                      size: (height * 0.12)
                          .clamp(14.0, 22.0),
                      color: const Color(0xFF003D32),
                    ),
                  ),
                ),

              ],
            );
          },
        ),
      ),
    );
  }
}