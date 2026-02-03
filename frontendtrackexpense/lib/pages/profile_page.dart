import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/helper/custom_text_field.dart';
import 'package:frontendtrackexpense/pages/auth/provider/firebase_auth_controller.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final colors = Theme.of(context).colorScheme;
    final primary = colors.primary;
    final secondary = colors.secondary;
    final tertiary = colors.tertiary;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Profile Page"),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          children: [
            BuildTextField(
              width: width,
              hintText: "Enter mobile number",
              obscure: false,
              label: "Mobile Number",
              icon: CupertinoIcons.phone,
              keyboard: TextInputType.phone,
              controller: phoneController,
              tertiary: tertiary,
            ),
            SizedBox(height: 20),
            Consumer<FirebaseAuthController>(
              builder: (context, provider, child) {
                return Center(
                  child: InkWell(
                    onTap: () {
                      provider.updateUserDetails(
                        context,
                        phoneController.text.trim(),
                      );
                    },
                    child: Container(
                      width: 160,
                      height: 50,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black54.withValues(alpha: 10),
                            blurRadius: 5,
                            offset: const Offset(2, 2),
                            spreadRadius: 1,
                          ),
                        ],
                        color: tertiary,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          provider.isLoading ? "Loading.." : "Update profile",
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
          ],
        ),
      ),
    );
  }
}
