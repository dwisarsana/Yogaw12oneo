import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';

class MoodSlider extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  const MoodSlider({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: YogaColors.deepCharcoal,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: const TextStyle(
                color: YogaColors.sageGreen,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CupertinoSlider(
          activeColor: YogaColors.sageGreen,
          thumbColor: YogaColors.sageGreen,
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
