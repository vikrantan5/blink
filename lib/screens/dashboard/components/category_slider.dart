import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class CategorySlider extends StatelessWidget {
  const CategorySlider({super.key});

  static final List<Map<String, String>> categories = [
    {'name': 'Atta', 'icon': '🌾'},
    {'name': 'Rice', 'icon': '🍚'},
    {'name': 'Dal', 'icon': '🫘'},
    {'name': 'Oil', 'icon': '🫗'},
    {'name': 'Sooji', 'icon': '🥣'},
    {'name': 'Besan', 'icon': '🌰'},
    {'name': 'Sugar', 'icon': '🍬'},
    {'name': 'Salt', 'icon': '🧂'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.lightYellow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primaryYellow.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      category['icon']!,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category['name']!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
