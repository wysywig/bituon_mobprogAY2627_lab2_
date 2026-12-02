import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = Icons.info_outline,
  });

  final String name;
  final String post;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: mutedColor),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 15,
                  color: primaryColor,
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(height: 4),
                Text(post),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(color: mutedColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
