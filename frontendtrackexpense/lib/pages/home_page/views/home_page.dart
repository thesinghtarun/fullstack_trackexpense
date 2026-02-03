import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/const/app_color.dart';
import 'package:frontendtrackexpense/pages/auth/provider/firebase_auth_controller.dart';
import 'package:frontendtrackexpense/pages/faq_page.dart';
import 'package:frontendtrackexpense/pages/home_page/widgets/setting_widgets.dart';
import 'package:frontendtrackexpense/pages/privacy_policy_page.dart';
import 'package:frontendtrackexpense/pages/profile_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FirebaseAuthController>(
        context,
        listen: false,
      ).loadUserDataIfLoggedIn();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final primaryColor = Theme.of(context).primaryColor;
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final tertiaryColor = Theme.of(context).colorScheme.tertiary;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20.0, top: 40, right: 20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ProfilePage()),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: tertiaryColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        height: 40,
                        width: 40,
                        child: Center(child: Icon(CupertinoIcons.person_fill)),
                      ),
                    ),
                    SizedBox(width: 5),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Welcome", style: TextStyle(fontSize: 8)),

                        Consumer<FirebaseAuthController>(
                          builder: (context, provider, child) {
                            if (provider.isLoading) {
                              return CircularProgressIndicator();
                            }
                            if (provider.userData?['user']['name'] == null) {
                              return Text("No user data");
                            }
                            return Text(
                              provider.userData!['user']['name'],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                Consumer<FirebaseAuthController>(
                  builder: (context, provider, child) {
                    return InkWell(
                      onTap: () => openSettingsDialog(
                        context,
                        provider,
                        primaryColor,
                        secondaryColor,
                        tertiaryColor,
                      ),
                      child: Icon(CupertinoIcons.settings),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: 20),
            Card(
              elevation: 6,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                width: width,
                height: 170,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryColor, secondaryColor, tertiaryColor],
                    begin: AlignmentGeometry.topLeft,
                    end: AlignmentGeometry.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Total Balance",
                        style: TextStyle(
                          color: AppColors.lightFont,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "\$ 50000",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: AppColors.lightFont,
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: const Color.fromARGB(
                                    255,
                                    93,
                                    212,
                                    154,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    CupertinoIcons.down_arrow,
                                    color: Colors.white,
                                    size: 10,
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                              Column(
                                children: [
                                  Text(
                                    "Income",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "250000",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: const Color.fromARGB(
                                    255,
                                    212,
                                    93,
                                    103,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    CupertinoIcons.up_arrow,
                                    color: Colors.white,
                                    size: 10,
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                              Column(
                                children: [
                                  Text(
                                    "Expenses",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    "8000",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Transactions",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  "View All",
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return listTile(
                    context,
                    primaryColor,
                    secondaryColor,
                    tertiaryColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget listTile(
    BuildContext context,
    Color primaryColor,
    Color secondaryColor,
    Color tertiaryColor,
  ) {
    return Card(
      color: Theme.of(context).brightness == Brightness.light
          ? Colors.white
          : const Color.fromARGB(69, 56, 55, 55),
      elevation: 0.5,
      child: SizedBox(
        height: 80,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: tertiaryColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(CupertinoIcons.flame_fill, color: Colors.white),
                  ),
                  SizedBox(width: 15),
                  Text("Food", style: TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "-\$280.00",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Today",
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void openSettingsDialog(
    BuildContext context,
    FirebaseAuthController provider,
    final primaryColor,
    final secondaryColor,
    final tertiaryColor,
  ) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Settings",
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) {
        return Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(color: Colors.black.withOpacity(0.2)),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Material(
                elevation: 2,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [primaryColor, secondaryColor, tertiaryColor],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),

                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.75,
                    height: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 40),
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            "Settings",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: tertiaryColor,
                            ),
                          ),
                        ),

                        SettingsItem(
                          icon: Icons.privacy_tip_outlined,
                          title: "Privacy Policy",
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PrivacyPolicyPage(),
                              ),
                            );
                          },
                        ),

                        SettingsItem(
                          icon: CupertinoIcons.question_circle,
                          title: "FAQs",
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => FaqPage()),
                            );
                          },
                        ),

                        const Spacer(),
                        SettingsItem(
                          icon: CupertinoIcons.profile_circled,
                          title: "Profile",
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => ProfilePage()),
                            );
                          },
                        ),

                        SettingsItem(
                          icon: Icons.logout,
                          title: "Sign Out",
                          isDanger: true,
                          onTap: () {
                            Navigator.pop(context);
                            provider.signOut(context);
                          },
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
      transitionBuilder: (_, animation, _, child) {
        final slideTween = Tween(begin: const Offset(1, 0), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            );

        final fadeTween = CurvedAnimation(
          parent: animation,
          curve: Curves.easeIn,
        );

        return FadeTransition(
          opacity: fadeTween,
          child: SlideTransition(position: slideTween, child: child),
        );
      },
    );
  }
}
