import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';

class FloorMaterialPicker extends StatelessWidget {
  final String selectedFlooring;
  final ValueChanged<String> onFlooringSelected;

  const FloorMaterialPicker({
    super.key,
    required this.selectedFlooring,
    required this.onFlooringSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Flooring',
          style: TextStyle(
            color: YogaColors.deepCharcoal,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: YogaStyles.floorings.map((flooring) {
            final isSelected = flooring == selectedFlooring;
            return GestureDetector(
              onTap: () => onFlooringSelected(flooring),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected ? YogaColors.deepCharcoal : YogaColors.warmLinen,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Text(
                  flooring,
                  style: TextStyle(
                    color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
