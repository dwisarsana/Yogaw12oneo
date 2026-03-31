import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';

class LightingAmbiencePicker extends StatelessWidget {
  final String selectedLighting;
  final ValueChanged<String> onLightingSelected;

  const LightingAmbiencePicker({
    super.key,
    required this.selectedLighting,
    required this.onLightingSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Lighting Ambience',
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
          children: YogaStyles.lightings.map((lighting) {
            final isSelected = lighting == selectedLighting;
            return GestureDetector(
              onTap: () => onLightingSelected(lighting),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? YogaColors.earthClay : YogaColors.warmLinen,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      CupertinoIcons.sun_max,
                      size: 18,
                      color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      lighting,
                      style: TextStyle(
                        color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
