import 'package:flikka_app/core/helpers/spacing.dart';
import 'package:flikka_app/core/theme/app_color.dart';
import 'package:flikka_app/core/theme/text_style.dart';
import 'package:flikka_app/features/auth/widgets/custome_text_field.dart';
import 'package:flikka_app/features/auth/widgets/login_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.primaryColor,
          title: Text("Login", style: Myfonts.font22Weight),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/Image & Text.png',
                width: 400,
                height: 300,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Email Address", style: Myfonts.font18Weight),
                ),
              ),
              verticalSpacing(10),
              CustomeTextField(hintText: "Email"),
              verticalSpacing(40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Password", style: Myfonts.font18Weight),
                ),
              ),
              verticalSpacing(10),
              CustomeTextField(hintText: "Password"),
              verticalSpacing(40),
              LoginButton(
                onPressed: () {
                  // Handle login action
                },
              ),
              verticalSpacing(20),
              Text(
                "----------------------or---------------------",
                style: Myfonts.font16Weight,
              ),
              verticalSpacing(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.facebook, size: 50),
                  horizntalSpacing(20),
                  Icon(Icons.g_mobiledata, size: 80),
                ],
              ),
              verticalSpacing(5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not you member?", style: Myfonts.font16Weight),
                  horizntalSpacing(5),
                  Text(
                    "Signup",
                    style: Myfonts.font16Weight.copyWith(
                      color: AppColor.buttonColor,
                    ),
                  ),
                ],
              ),
              verticalSpacing(30),
            ],
          ),
        ),
      ),
    );
  }
}
