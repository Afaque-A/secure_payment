import 'package:flutter/material.dart';
import 'package:secure_payment/utils/constants/colors.dart';
import 'package:secure_payment/utils/constants/sizes.dart';

class LoginTextField extends StatelessWidget {
  const LoginTextField({super.key, required this.icon, required this.title});

  final Icon icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: USizes.defaultSpace,
        vertical: USizes.defaultSpace,
      ),
      child: Row(
        children: [
          Icon(icon.icon, color: UColors.warning),
          SizedBox(width: 20),
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                labelText: title,

                hintStyle: TextStyle(color: UColors.black),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: UColors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: UColors.black),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
