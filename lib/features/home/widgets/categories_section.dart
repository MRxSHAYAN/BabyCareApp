import 'package:flutter/material.dart';

// Each category just needs a label and an icon
class _Cat {
  final String label;
  final IconData icon;
  const _Cat(this.label, this.icon);
}

const _cats = [
  _Cat('Baby Care',  Icons.child_care_rounded),
  _Cat('Skin Care',  Icons.spa_outlined),
  _Cat('Nutrition',  Icons.local_dining_outlined),
  _Cat('Bath Time',  Icons.bathtub_outlined),
  _Cat('Diapers',    Icons.baby_changing_station_outlined),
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_cats.length, (i) {
          final active = i == _selected;
          return GestureDetector(
            onTap: () => setState(() => _selected = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: EdgeInsets.only(right: i < _cats.length - 1 ? 10 : 0),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: active ? const Color(0xFF568BC6) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: active
                        ? const Color(0xFF568BC6).withValues(alpha: 0.25)
                        : Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _cats[i].icon,
                    size: 18,
                    color: active ? Colors.white : const Color(0xFF568BC6),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _cats[i].label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: active ? Colors.white : const Color(0xFF1A1D1F),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

