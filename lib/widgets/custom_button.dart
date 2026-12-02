import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = secondaryColor,
    this.outlineColor = mutedColor,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: fontColor,
        backgroundColor: buttonType == 'outlined' ? Colors.white : lightColor,
        minimumSize: const Size(100, 40),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(
          color: buttonType == 'outlined' ? outlineColor : Colors.transparent,
        ),
      ),
      child: Text(buttonName),
    );
  }
}
