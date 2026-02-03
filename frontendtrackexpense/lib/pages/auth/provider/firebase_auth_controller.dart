import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/api/api.dart';
import 'package:frontendtrackexpense/pages/auth/model/user_model.dart';
import 'package:frontendtrackexpense/pages/auth/view/sign_in_page.dart';
import 'package:frontendtrackexpense/pages/bottom_navigation/views/bottom_navigation_page.dart';

class FirebaseAuthController extends ChangeNotifier {
  //loader
  bool isLoading = false;

  //Firebase auth
  final FirebaseAuth auth = FirebaseAuth.instance;

  //userdata
  Map<dynamic, dynamic>? userData;

  //loadUserData
  Future<void> loadUserDataIfLoggedIn() async {
    final currentUser = auth.currentUser;
    if (currentUser != null) {
      isLoading = true;
      notifyListeners();
      try {
        userData = await Api.signIn(currentUser.email!);
        debugPrint("USERDATA: ${userData!['email']}");
      } catch (e) {
        debugPrint("Failed to load user data: $e");
      } finally {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  //handle email signin
  Future<void> signinWithEmailAndPassword(
    BuildContext context,
    String email,
    String password,
  ) async {
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("All fields are required")));
      return;
    }
    try {
      isLoading = true;
      notifyListeners();
      await auth.signInWithEmailAndPassword(email: email, password: password);
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => BottomNavigationPage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      debugPrint("Sign In Error: ${e.code}");
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message ?? "Sign in failed")));
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //handle email signup
  Future<void> signUpWithEmailAndPassword(
    BuildContext context,
    UserModel user,
  ) async {
    if (user.email.isEmpty || user.password.isEmpty) {
      debugPrint("All fields are required");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("All fields are required")));
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      final userFuture = auth.createUserWithEmailAndPassword(
        email: user.email,
        password: user.password,
      );

      // Wait for both Firebase signup and API call in parallel
      final userCred = await userFuture;
      final apiFuture = Api.signUp(
        user.name,
        user.email,
        user.password,
        userCred.user!.uid,
      );

      await apiFuture;

      await auth.signOut();

      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => SignInPage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      debugPrint("Sign Up Error: ${e.code}");
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message ?? "Sign up failed")));
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateUserDetails(
    BuildContext context,
    String phone,
  ) async {
    if (phone.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("All fields are required")));
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      final msg = await Api.updateUser(userData!['user']['email'], phone);

      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //handle email signout
  Future<void> signOut(BuildContext context) async {
    await auth.signOut();
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => SignInPage()),
      );
    }
  }
}
