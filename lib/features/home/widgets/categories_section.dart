import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class _Cat {
  final String label;
  final IconData icon;
  final Color bg;
  final Color fg;
  const _Cat(this.label, this.icon, this.bg, this.fg);
}

const _cats = [
  _Cat('Clothing',  Icons.checkroom_outlined,  AppColors.catClothing, AppColors.primaryDark),
  _Cat('Feeding',   Icons.local_cafe_outlined,  AppColors.catFeeding,  AppColors.success),
  _Cat('Toys',      Icons.toys_outlined,        AppColors.catToys,     AppColors.warning),
  _Cat('Baby Care', Icons.child_care_outlined,  AppColors.catCare,     AppColors.error),
  _Cat('Nursery',   Icons.bed_outlined,         AppColors.catNursery,  AppColors.primaryDark),
  _Cat('Baby Gear', Icons.stroller_outlined,    AppColors.catGear,     AppColors.primary),
];

class CategoriesSection extends StatefulWidget {
  const CategoriesSection({super.key});

  @override
  State<CategoriesSection> createState() => _CategoriesSectionState();
}

class _CategoriesSectionState extends State<CategoriesSection> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) {
          final active = i == _selected;
          final c = _cats[i];
          return GestureDetector(
            onTap: () => setState(() => _selected = i),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active ? AppColors.primary : c.bg,
                    // Always supply a border so AnimatedContainer can interpolate.
                    border: Border.all(
                      color: active ? Colors.transparent : AppColors.border,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    c.icon,
                    size: 22,
                    color: active ? AppColors.surface : c.fg,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? AppColors.primary : AppColors.secondaryText,
                  ),
                  child: Text(c.label),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
