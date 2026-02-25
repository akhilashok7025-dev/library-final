import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../../data/models/book_model.dart';
import '../../../data/models/transaction_model.dart';

class HomeController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthController _authController = Get.find<AuthController>();

  final RxList<Book> featuredBooks = <Book>[].obs;
  final RxList<TransactionModel> recentActivities = <TransactionModel>[].obs;
  final RxList<TransactionModel> allUserTransactions = <TransactionModel>[].obs;
  final RxInt borrowedCount = 0.obs;
  final RxInt historyCount = 0.obs;
  final RxBool isLoading = false.obs;
  final RxBool isBooksLoading = true.obs;
  final RxBool isActivitiesLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFeaturedBooks();
    fetchUserActivities();
  }

  void fetchFeaturedBooks() {
    isBooksLoading.value = true;
    _firestore.collection('books').limit(5).snapshots().listen((snapshot) async {
      if (snapshot.docs.isEmpty) {
        await seedSampleBooks();
      } else {
        featuredBooks.value = snapshot.docs.map((doc) => Book.fromMap(doc.data(), doc.id)).toList();
        isBooksLoading.value = false;
      }
    }, onError: (e) {
      isBooksLoading.value = false;
    });
  }

  Future<void> seedSampleBooks() async {
    final sampleBooks = [
      Book(
        title: 'The Great Flutter', 
        author: 'Dash Dart', 
        isbn: '978-1', 
        quantity: 10, 
        available: 8, 
        category: 'Tech',
        imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?q=80&w=1000&auto=format&fit=crop'
      ),
      Book(
        title: 'Firebase Secrets', 
        author: 'Cloud Master', 
        isbn: '978-2', 
        quantity: 5, 
        available: 5, 
        category: 'Tech',
        imageUrl: 'https://images.unsplash.com/photo-1512314889357-e157c22f938d?q=80&w=1000&auto=format&fit=crop'
      ),
      Book(
        title: 'UI Design Magic', 
        author: 'Pixel Perfect', 
        isbn: '978-3', 
        quantity: 12, 
        available: 12, 
        category: 'Design',
        imageUrl: 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?q=80&w=1000&auto=format&fit=crop'
      ),
      Book(
        title: 'Library Logic', 
        author: 'Code Wright', 
        isbn: '978-4', 
        quantity: 7, 
        available: 7, 
        category: 'Education',
        imageUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?q=80&w=1000&auto=format&fit=crop'
      ),
      Book(
        title: 'Future of Mobile', 
        author: 'Tech Guru', 
        isbn: '978-5', 
        quantity: 9, 
        available: 9, 
        category: 'Tech',
        imageUrl: 'https://images.unsplash.com/photo-1526406915844-3c4aec7245b1?q=80&w=1000&auto=format&fit=crop'
      ),
    ];

    final batch = _firestore.batch();
    for (var book in sampleBooks) {
      final docRef = _firestore.collection('books').doc();
      batch.set(docRef, book.toMap());
    }
    await batch.commit();
    isBooksLoading.value = false;
  }

  void fetchUserActivities() {
    final user = _authController.user.value;
    if (user != null) {
      isActivitiesLoading.value = true;
      _firestore
          .collection('transactions')
          .where('memberId', isEqualTo: user.uid)
          .snapshots()
          .listen((snapshot) {
        final allTransactions = snapshot.docs
            .map((doc) => TransactionModel.fromMap(doc.data(), doc.id))
            .toList();
        
        allUserTransactions.value = allTransactions;
        borrowedCount.value = allTransactions.where((t) => t.status == 'Issued' || t.status == 'Reserved').length;
        historyCount.value = allTransactions.where((t) => t.status == 'Returned').length;
        
        allTransactions.sort((a, b) => b.issueDate.compareTo(a.issueDate));
        recentActivities.value = allTransactions.take(5).toList();
        isActivitiesLoading.value = false;
      }, onError: (e) {
        isActivitiesLoading.value = false;
      });
    } else {
      isActivitiesLoading.value = false;
    }
  }

  bool isBookBorrowed(String bookId) {
    return allUserTransactions.any((t) => t.bookId == bookId && (t.status == 'Requested' || t.status == 'Reserved' || t.status == 'Issued'));
  }

  String getBookStatus(String bookId) {
    final t = allUserTransactions.firstWhereOrNull((t) => t.bookId == bookId && (t.status == 'Requested' || t.status == 'Reserved' || t.status == 'Issued'));
    return t?.status ?? '';
  }

  Future<void> handleBookAction(Book book) async {
    if (isBookBorrowed(book.id ?? '')) {
      await requestReturn(book);
    } else {
      await reserveBook(book);
    }
  }

  Future<void> reserveBook(Book book) async {
    final user = _authController.user.value;
    if (user == null) {
      Get.snackbar('Error', 'You must be logged in to reserve a book.');
      return;
    }

    if (book.available <= 0) {
      Get.snackbar('Unavailable', 'This book is currently out of stock.');
      return;
    }

    try {
      isLoading.value = true;
      final transactionRef = _firestore.collection('transactions').doc();
      final transaction = TransactionModel(
        id: transactionRef.id,
        bookId: book.id ?? '',
        bookTitle: book.title,
        memberId: user.uid,
        memberName: user.email?.split('@')[0] ?? 'Unknown Member',
        issueDate: DateTime.now(),
        status: 'Requested',
        isReturned: false,
      );

      WriteBatch batch = _firestore.batch();
      batch.set(transactionRef, transaction.toMap());
      if (book.id != null) {
        batch.update(_firestore.collection('books').doc(book.id!), {
          'available': FieldValue.increment(-1),
        });
      }
      
      await batch.commit();

      Get.snackbar('Request Sent', 'Book request sent. Please wait for admin approval.', 
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      
    } catch (e) {
      Get.snackbar('Error', 'Failed to reserve book: $e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> requestReturn(Book book) async {
    final user = _authController.user.value;
    if (user == null) return;

    final activeTransaction = allUserTransactions.firstWhereOrNull(
      (t) => t.bookId == book.id && (t.status == 'Issued')
    );

    if (activeTransaction == null) {
       // Check if already pending
       final pendingTransaction = allUserTransactions.firstWhereOrNull(
        (t) => t.bookId == book.id && (t.status == 'Return Pending')
      );
      if (pendingTransaction != null) {
        Get.snackbar('Pending', 'Return request already sent. Waiting for approval.', backgroundColor: Colors.orange, colorText: Colors.white);
      }
      return;
    }

    try {
      isLoading.value = true;
      
      // Update transaction status to Return Pending
      await _firestore.collection('transactions').doc(activeTransaction.id).update({
        'status': 'Return Pending',
      });

      // Do NOT increment availability yet
      
      Get.snackbar('Return Requested', 'Return request sent. Admin will verify shortly.', 
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to request return: $e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
