import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class MainController extends ChangeNotifier {
  //current user
  final currentUser = FirebaseAuth.instance.currentUser;
}
