import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/pages/auth/model/user_model.dart';
import 'package:frontendtrackexpense/pages/auth/provider/firebase_auth_controller.dart';
import 'package:frontendtrackexpense/pages/auth/view/sign_in_page.dart';
import 'package:provider/provider.dart';

class SignUppage extends StatelessWidget {
  SignUppage({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final colors = Theme.of(context).colorScheme;
    final primary = colors.primary;
    final secondary = colors.secondary;
    final tertiary = colors.tertiary;
    return Scaffold(
      body: Stack(
        children: [
          // Logo at the top
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Image.asset(
                "assets/images/trackexpense_splash.png",
                width: width / 2,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Gradient container
          Positioned(
            top: width / 1.5,
            left: 0,
            right: 0,
            bottom: 0, // fill remaining screen
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [primary, secondary, tertiary],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 5,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Scrollable column inside container
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: 24),

                              // Intro text
                              Text(
                                "Sign Up",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Centered TextField
                              BuildTextField(
                                width: width,
                                hintText: "Enter name",
                                obscure: false,
                                label: "Name",
                                icon: CupertinoIcons.person,
                                keyboard: TextInputType.text,
                                controller: nameController,
                                tertiary: tertiary,
                              ),
                              SizedBox(height: 20),
                              BuildTextField(
                                width: width,
                                hintText: "Enter email",
                                obscure: false,
                                label: "Email",
                                icon: CupertinoIcons.mail,
                                keyboard: TextInputType.emailAddress,
                                controller: emailController,
                                tertiary: tertiary,
                              ),
                              SizedBox(height: 20),
                              BuildTextField(
                                width: width,
                                hintText: "Enter Password",
                                obscure: true,
                                label: "Password",
                                icon: CupertinoIcons.lock,
                                keyboard: TextInputType.name,
                                controller: passwordController,
                                tertiary: tertiary,
                              ),

                              const SizedBox(height: 20),

                              Consumer<FirebaseAuthController>(
                                builder: (context, provider, child) {
                                  return Center(
                                    child: InkWell(
                                      onTap: provider.isLoading
                                          ? () {}
                                          : () {
                                              final user = UserModel(
                                                name: nameController.text
                                                    .toString(),
                                                email: emailController.text
                                                    .trim(),
                                                password: passwordController
                                                    .text
                                                    .trim()
                                                    .toString(),
                                              );
                                              provider
                                                  .signUpWithEmailAndPassword(
                                                    context,
                                                    user,
                                                  );
                                            },
                                      child: Container(
                                        width: 160,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black54.withValues(
                                                alpha: 10,
                                              ),
                                              blurRadius: 5,
                                              offset: const Offset(2, 2),
                                              spreadRadius: 1,
                                            ),
                                          ],
                                          color: tertiary,
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            provider.isLoading
                                                ? "Loading.."
                                                : "Sign Up",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                              SizedBox(height: 10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Already an account?",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),

                                  TextButton(
                                    onPressed: () => Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => SignInPage(),
                                      ),
                                    ),
                                    child: Text(
                                      "Sign In",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "Privacy Policy",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BuildTextField extends StatelessWidget {
  const BuildTextField({
    super.key,
    required this.width,
    required this.controller,
    required this.tertiary,
    required this.hintText,
    required this.obscure,
    required this.icon,
    required this.label,
    required this.keyboard,
  });

  final double width;
  final String hintText;
  final TextEditingController controller;
  final bool obscure;
  final IconData icon;
  final String label;
  final TextInputType keyboard;
  final Color tertiary;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width * 0.9,
        child: TextField(
          controller: controller,
          obscureText: obscure ? true : false,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: keyboard,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.blueAccent),

            // 👇 White border when NOT focused
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.white, width: 1.5),
            ),

            // 👇 Tertiary border when focused
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2),
            ),

            labelText: label,
            labelStyle: TextStyle(fontSize: 15, color: Colors.white),
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
