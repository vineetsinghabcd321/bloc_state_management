import 'package:bloc_clean_coding/config/color/app_color.dart';
import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback onPress;
  const RoundButton({super.key, required this.title, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: 1),
          color: AppColor.buttonColor,
        ),
        child: Center(child: Text(title)),
      ),
    );
  }
}
