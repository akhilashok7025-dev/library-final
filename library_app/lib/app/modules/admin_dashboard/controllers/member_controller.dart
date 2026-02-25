import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/models/member_model.dart';
import 'package:flutter/material.dart';

class MemberController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxList<Member> members = <Member>[].obs;

  @override
  void onInit() {
    super.onInit();
    members.bindStream(streamMembers());
  }

  Stream<List<Member>> streamMembers() {
    return _firestore.collection('members').snapshots().map((query) {
      return query.docs.map((doc) => Member.fromMap(doc.data(), doc.id)).toList();
    });
  }

  Future<void> addMember(Member member) async {
    try {
      await _firestore.collection('members').add(member.toMap());
      Get.back();
      Get.snackbar('Success', 'Member added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add member: \$e');
    }
  }

   Future<void> updateMember(Member member) async {
    try {
      await _firestore.collection('members').doc(member.id).update(member.toMap());
      Get.back();
      Get.snackbar('Success', 'Member updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update member: \$e');
    }
  }

  Future<void> deleteMember(String id) async {
    try {
      await _firestore.collection('members').doc(id).delete();
      Get.snackbar('Success', 'Member deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete member: \$e');
    }
  }
}
