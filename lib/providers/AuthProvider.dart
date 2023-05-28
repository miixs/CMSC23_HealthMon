import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../api/FirebaseAuthAPI.dart';

class AuthProvider with ChangeNotifier {
  late FirebaseAuthAPI authService;
  late Stream<User?> uStream;
  User? userObj;
  String uid = "";

  AuthProvider() {
    authService = FirebaseAuthAPI();
    fetchAuthentication();
  }

  String get userId => uid;
  Stream<User?> get userStream => uStream;

  setUid(String uid) {
    this.uid = uid;
  }

  void fetchAuthentication() {
    uStream = authService.getUser();
    notifyListeners();
  }

  Future<String> signUp(String email, String password) async {
    String message = await authService.signUp(email, password);
    notifyListeners();
    return message;
  }

  Future<String> signIn(String email, String password) async {
    String message = await authService.signIn(email, password);
    notifyListeners();
    return message;
  }

  Future<void> signOut() async {
    await authService.signOut();
    notifyListeners();
  }
}
