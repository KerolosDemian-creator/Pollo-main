import 'package:flutter/material.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/features/home/presentation/views/widgets/home/home_grid/home_grid_view_builder.dart';

class HomeGrid extends StatelessWidget {
  const HomeGrid({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyles.style20SemiBold(),
          ),
          // const SizedBox(height: 12),
          const HomeGridViewBuilder(),
        ],
      ),
    );
  }
}
