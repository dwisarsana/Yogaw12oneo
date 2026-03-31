import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';

class YogaStyleSelector extends StatelessWidget {
  final String selectedStyle;
  final ValueChanged<String> onStyleSelected;

  const YogaStyleSelector({
    super.key,
    required this.selectedStyle,
    required this.onStyleSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Yoga Style',
          style: TextStyle(
            color: YogaColors.deepCharcoal,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: YogaStyles.styles.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final style = YogaStyles.styles[index];
              final isSelected = style == selectedStyle;
              return GestureDetector(
                onTap: () => onStyleSelected(style),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 140,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected ? YogaColors.sageGreen : YogaColors.warmLinen,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: YogaColors.sageGreen.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        CupertinoIcons.circle_grid_hex,
                        color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        style,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
