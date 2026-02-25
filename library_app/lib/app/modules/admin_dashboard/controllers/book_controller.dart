import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/models/book_model.dart';
import 'package:flutter/material.dart';
import '../views/qr_scanner_view.dart';

class BookController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxList<Book> books = <Book>[].obs;

  @override
  void onInit() {
    super.onInit();
    books.bindStream(streamBooks());
  }

  Stream<List<Book>> streamBooks() {
    return _firestore.collection('books').snapshots().map((query) {
      return query.docs.map((doc) => Book.fromMap(doc.data(), doc.id)).toList();
    });
  }

  Future<void> addBook(Book book) async {
    try {
      await _firestore.collection('books').add(book.toMap());
      Get.back();
      Get.snackbar('Success', 'Book added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add book: \$e');
    }
  }

  Future<void> updateBook(Book book) async {
    try {
      await _firestore.collection('books').doc(book.id).update(book.toMap());
      Get.back();
      Get.snackbar('Success', 'Book updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update book: \$e');
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      await _firestore.collection('books').doc(id).delete();
      Get.snackbar('Success', 'Book deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete book: \$e');
    }
  }

  void scanBook() async {
    final result = await Get.to(() => const QRScannerView());
    if (result != null) {
      Get.snackbar('Scanned Code', result.toString());
      // TODO: Handle the scanned code (e.g., search book or pre-fill form)
    }
  }
}
