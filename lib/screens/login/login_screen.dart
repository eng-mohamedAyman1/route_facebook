import 'package:flutter/material.dart';
import 'package:untitled/core/utils/app_assets.dart';
import 'package:untitled/core/utils/app_validator.dart';
import 'package:untitled/screens/home/home_screen.dart';

import '../../core/utils/app_colors.dart';
import 'widget/customTextFormField.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = "/LoginScreen";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.white,
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppImages.logo, width: width * .3),
              SizedBox(height: height * .04),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      validation: (email) =>
                          AppValidator.validateEmail(email),
                      controller: emailController,
                      hintText: "Mobile Number or Email Address",
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: height * .04),
                    CustomTextFormField(
                      validation: AppValidator.validatePassword,
                      controller: passwordController,
                      hintText: "Password",
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      isPassword: true,
                    ),
                    SizedBox(height: height * .06),
                     ElevatedButton(
                        onPressed:  () {
                          if(formKey.currentState!.validate()){
                            Navigator.pushReplacementNamed(context,HomeScreen.routeName);
                          }},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: AppColors.white,
                          minimumSize: Size(width, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          "Login ",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                          ),
                        ),

                      ),

                    SizedBox(height: height * .04),
                    InkWell(
                      child: Text(
                        "Forgotten Password ?",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w400,
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
            ElevatedButton(
              onPressed: () {
                if(formKey.currentState!.validate()){
                  Navigator.pushReplacementNamed(context,HomeScreen.routeName);
              }},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.blue,
                minimumSize: Size(width, 50),
                side: BorderSide(
                color: AppColors.blue,
                width: 1.5,
              ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              child: Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
              SizedBox(height: height * .04),
              Image.asset(AppImages.brandingAndroid12, width: width * .3),
            ],
          ),
        ),
      ),
    );
  }
}
