import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../resources/app_images.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = const [
      _ProductItem(
        title: 'Boxy Work Jacket',
        subtitle: '14oz matte cotton canvas',
        price: '\$340',
        imagePath: AppImages.backGround_B,
      ),
      _ProductItem(
        title: 'Ribbed Merino Knit',
        subtitle: 'Orange virgin wool knit',
        price: '\$260',
        imagePath: AppImages.backGround_O,
      ),
      _ProductItem(
        title: 'Pleated Wool Trouser',
        subtitle: 'Wide-leg tailored drape',
        price: '\$290',
        imagePath: AppImages.backGround_B,
      ),
      _ProductItem(
        title: 'Structured Tote',
        subtitle: 'Full-grain black calfskin',
        price: '\$420',
        imagePath: AppImages.backGround_O,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'STYLED',
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryBlack, width: 1.5),
                  ),
                  child: const Icon(
                    Icons.shopping_bag_outlined,
                    size: 20,
                    color: AppColors.primaryBlack,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(color: AppColors.primaryBlack, thickness: 1.5, height: 1),
            const SizedBox(height: 16),

            // Search bar
            Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border.all(color: AppColors.primaryBlack, width: 1.5),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search garments, fabrics...',
                  hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 13),
                  prefixIcon: Icon(Icons.search, color: AppColors.primaryBlack, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Hero card + NEW SEASON badge
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primaryBlack, width: 1.5),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      AppImages.homeHero,
                      width: double.infinity,
                      height: 310,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: -10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        border: Border.all(color: AppColors.primaryBlack, width: 1.5),
                      ),
                      child: const Text(
                        'NEW SEASON',
                        style: TextStyle(
                          color: AppColors.primaryBlack,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'THE RAIL',
              style: TextStyle(
                color: AppColors.primaryBlack,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),

            // Products list
            ...products.map(
              (item) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  border: Border.all(color: AppColors.primaryBlack, width: 1.5),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 54,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryBlack, width: 1.2),
                      ),
                      child: item.imagePath != null
                          ? Image.asset(
                              item.imagePath!,
                              fit: BoxFit.contain,
                            )
                          : Icon(
                              Icons.checkroom_outlined,
                              color: item.isOrange ? AppColors.accent : AppColors.primaryBlack,
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              color: AppColors.primaryBlack,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      color: AppColors.primaryBlack,
                      child: Text(
                        item.price,
                        style: const TextStyle(
                          color: AppColors.background,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductItem {
  final String title;
  final String subtitle;
  final String price;
  final String? imagePath;
  final bool isOrange;

  const _ProductItem({
    required this.title,
    required this.subtitle,
    required this.price,
    this.imagePath,
    this.isOrange = false,
  });
}
