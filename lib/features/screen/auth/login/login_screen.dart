import 'package:flutter/material.dart';
import 'package:secure_payment/commons_widgets/uelevated_button.dart';
import 'package:secure_payment/features/screen/auth/login/widget/login_text_field.dart';
import 'package:secure_payment/utils/constants/colors.dart';
import 'package:secure_payment/utils/constants/sizes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.primary,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: USizes.appBarHeight),
            Center(
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: UColors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Image(
                  image: AssetImage('assets/images/Image.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: USizes.spaceBtwSections),
            Text(
              'SocialShare!',
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: UColors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),

            Text(
              'Connect and share effortlessly',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: UColors.black),
            ),

            SizedBox(height: USizes.spaceBtwSections),
            LoginTextField(
              icon: Icon(Icons.mark_email_read_outlined),
              title: 'Email',
            ),

            SizedBox(height: USizes.spaceBtwInputFields),

            Transform.translate(
              offset: Offset(0, -30),

              child: LoginTextField(
                icon: Icon(Icons.lock_outline),
                title: 'Password',
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Transform.translate(
                offset: Offset(0, -45),
                child: Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot your Password?',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(color: UColors.warning),
                    ),
                  ),
                ),
              ),
            ),

            Transform.translate(
              offset: Offset(0, -60),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: UelevatedButton(onPressed: () {}, title: 'Sign in'),
              ),
            ),

            Row(
              children: [
                Expanded(child: Divider(indent: 30, endIndent: 10)),
                Text('or'),
                Expanded(child: Divider(indent: 10, endIndent: 30)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
