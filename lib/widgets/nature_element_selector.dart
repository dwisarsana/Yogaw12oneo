import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';

class NatureElementSelector extends StatelessWidget {
  final String selectedElement;
  final ValueChanged<String> onElementSelected;

  const NatureElementSelector({
    super.key,
    required this.selectedElement,
    required this.onElementSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Natural Elements',
          style: TextStyle(
            color: YogaColors.deepCharcoal,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: YogaStyles.naturalElements.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final element = YogaStyles.naturalElements[index];
              final isSelected = element == selectedElement;
              return GestureDetector(
                onTap: () => onElementSelected(element),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 100,
                  decoration: BoxDecoration(
                    color: isSelected ? YogaColors.sageGreen : YogaColors.softSand,
                    borderRadius: BorderRadius.circular(36),
                    border: Border.all(
                      color: isSelected ? YogaColors.sageGreen : YogaColors.earthClay.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        CupertinoIcons.leaf_arrow_circlepath,
                        color: isSelected ? CupertinoColors.white : YogaColors.sageGreen,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        element,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                          fontSize: 12,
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
