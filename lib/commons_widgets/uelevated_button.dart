import 'package:flutter/material.dart';
import 'package:secure_payment/utils/constants/colors.dart';

class UelevatedButton extends StatelessWidget {
  const UelevatedButton({super.key, required this.title, required this.onPressed});

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return   GestureDetector(
      onTap: onPressed,
      child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: UColors.buttonPrimary,
                      borderRadius: BorderRadius.circular(12),
                    ),
      
                    child: Center(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: UColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
    );
  }
}