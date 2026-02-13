import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:secure_payment/commons_widgets/uelevated_button.dart';
import 'package:secure_payment/features/screen/auth/login/login_screen.dart';
import 'package:secure_payment/utils/constants/colors.dart';
import 'package:secure_payment/utils/constants/sizes.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.primary,

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Top Logo Row
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: USizes.appBarHeight,
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    decoration: BoxDecoration(
                      color: UColors.info,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.share, color: UColors.white),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'SocialShare',
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: UColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            /// Lottie
            SizedBox(
              height: 310,
              width: 310,
              child: Lottie.asset(
                'assets/animations/branndsjet application development.json',
              ),
            ),

            SizedBox(height: USizes.spaceBtwSections * 3),

            /// Text Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Connect and Share',
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Easily share updates, links, and engage with friends on your social network.',
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Color(0xFF9E9E9E),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            Spacer(),

            /// Button
            UelevatedButton(
              onPressed: () {
                Get.to(() => LoginScreen());
              },
              title: 'Join Now',
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
