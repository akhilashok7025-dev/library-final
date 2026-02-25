import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Rx<User?> user = Rx<User?>(null);
  final isLoading = false.obs;
  final isAdmin = false.obs;
  final showPassword = false.obs;

  void togglePasswordVisibility() => showPassword.value = !showPassword.value;

  @override
  void onInit() {
    super.onInit();
    try {
      user.bindStream(_auth.authStateChanges());
      ever(user, _initialScreen);
    } catch (e) {
      print('AuthController check: Firebase not initialized yet');
    }
  }

  _initialScreen(User? user) async {
    if (user == null) {
      Get.offAllNamed(Routes.LOGIN);
    } else {
      await _checkUserRole(user.uid);
      if (isAdmin.value) {
        Get.offAllNamed(Routes.ADMIN_DASHBOARD);
      } else {
        Get.offAllNamed(Routes.HOME);
      }
    }
  }

  Future<void> _checkUserRole(String uid) async {
    try {
      final doc = await _firestore.collection('members').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        final role = doc.data()!['role'];
        isAdmin.value = role == 'admin';
      } else {
        isAdmin.value = false;
      }
    } catch (e) {
      print('Error checking user role: \$e');
      isAdmin.value = false;
    }
  }

  Future<void> register(String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      // Create member document with default 'member' role
      await _firestore.collection('members').doc(cred.user!.uid).set({
        'name': email.split('@')[0], // Default name
        'email': email,
        'phone': '',
        'active': true,
        'role': 'member',
      });
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Registration Error", e.message ?? e.code, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Error", e.message ?? e.code, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    isAdmin.value = false;
  }

  Future<void> sendPasswordResetEmail(String email) async {
    if (email.isEmpty) {
      Get.snackbar("Error", "Please enter your email address first", snackPosition: SnackPosition.BOTTOM);
      return;
    }
    try {
      await _auth.sendPasswordResetEmail(email: email);
      Get.snackbar("Success", "Password reset email sent to $email", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Temporary method to promote current user to admin
  Future<void> makeMeAdmin() async {
    if (user.value != null) {
      await _firestore.collection('members').doc(user.value!.uid).update({'role': 'admin'});
      isAdmin.value = true;
      Get.snackbar('Success', 'You are now an Admin');
    }
  }
}
