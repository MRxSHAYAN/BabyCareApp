import 'package:babycare/features/appbarnav/appbar_nav.dart';
import 'package:babycare/features/home/widgets/feature_product.dart';
import 'package:babycare/features/home/widgets/search_bar_widget.dart';
import 'package:babycare/features/home/widgets/best_sellers_section.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: const AppbarNav(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            SearchBarWidget(),
            SizedBox(height: 20),
            FeatureProduct(),
            SizedBox(height: 10),
            BestSellersSection(),
          ],
        ),
      ),
    );
  }
}
