import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/models/book_model.dart';
import '../../../data/models/member_model.dart';

class CirculationController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  // For selection in UI
  final RxList<Book> availableBooks = <Book>[].obs;
  final RxList<Member> activeMembers = <Member>[].obs;

  final selectedBook = Rx<Book?>(null);
  final selectedMember = Rx<Member?>(null);

  @override
  void onInit() {
    super.onInit();
    transactions.bindStream(streamTransactions());
    // Ideally we might want to fetch these only when needed or keep them synced in their own controllers
    // For simplicity, we'll fetch them here or rely on other controllers if we injected them.
    // Let's stream them for real-time updates:
    availableBooks.bindStream(_firestore.collection('books').where('available', isGreaterThan: 0).snapshots().map((q) => q.docs.map((d) => Book.fromMap(d.data(), d.id)).toList()));
    activeMembers.bindStream(_firestore.collection('members').where('active', isEqualTo: true).snapshots().map((q) => q.docs.map((d) => Member.fromMap(d.data(), d.id)).toList()));
  }

  Stream<List<TransactionModel>> streamTransactions() {
    return _firestore.collection('transactions').orderBy('issueDate', descending: true).snapshots().map((query) {
      return query.docs.map((doc) => TransactionModel.fromMap(doc.data(), doc.id)).toList();
    });
  }

  Future<void> issueBook() async {
    if (selectedBook.value == null || selectedMember.value == null) {
      Get.snackbar('Error', 'Please select a book and a member');
      return;
    }

    try {
      final transaction = TransactionModel(
        bookId: selectedBook.value!.id!,
        bookTitle: selectedBook.value!.title,
        memberId: selectedMember.value!.id!,
        memberName: selectedMember.value!.name,
        issueDate: DateTime.now(),
      );

      // 1. Create Transaction
      await _firestore.collection('transactions').add(transaction.toMap());

      // 2. Decrease Book Availability
      // Note: In a real app, use a Transaction (Firestore Transaction) to ensure atomicity
      await _firestore.collection('books').doc(selectedBook.value!.id).update({
        'available': FieldValue.increment(-1),
      });

      Get.back();
      Get.snackbar('Success', 'Book issued successfully');
      selectedBook.value = null;
      selectedMember.value = null;

    } catch (e) {
      Get.snackbar('Error', 'Failed to issue book: \$e');
    }
  }

  // User action: Request to return a book
  Future<void> requestReturn(TransactionModel transaction) async {
    try {
      await _firestore.collection('transactions').doc(transaction.id).update({
        'status': 'Return Pending',
      });
      Get.snackbar('Success', 'Return requested. Waiting for admin approval.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to request return: $e');
    }
  }

  // Admin action: Confirm return (physical verification)
  Future<void> confirmReturn(TransactionModel transaction) async {
    try {
      // 1. Update Transaction
      await _firestore.collection('transactions').doc(transaction.id).update({
        'returnDate': Timestamp.now(),
        'isReturned': true,
        'status': 'Returned',
      });

      // 2. Increase Book Availability
      await _firestore.collection('books').doc(transaction.bookId).update({
        'available': FieldValue.increment(1),
      });

      Get.snackbar('Success', 'Book return verified and stock updated.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to confirm return: $e');
    }
  }

  // Deprecated: Use confirmReturn instead
  Future<void> returnBook(TransactionModel transaction) async {
     await confirmReturn(transaction);
  }

  Future<void> approveRequest(TransactionModel transaction) async {
    try {
      await _firestore.collection('transactions').doc(transaction.id).update({
        'status': 'Issued',
      });
      Get.snackbar('Success', 'Request approved. Book is now issued.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to approve request: $e');
    }
  }

  Future<void> rejectRequest(TransactionModel transaction) async {
    try {
      WriteBatch batch = _firestore.batch();
      
      // 1. Delete/Cancel transaction (or set status to Rejected)
      // For simplicity, let's set status to Rejected so we keep the history
      batch.update(_firestore.collection('transactions').doc(transaction.id), {
        'status': 'Rejected',
      });

      // 2. Return book to availability
      batch.update(_firestore.collection('books').doc(transaction.bookId), {
        'available': FieldValue.increment(1),
      });

      await batch.commit();
      Get.snackbar('Rejected', 'Request rejected. Book availability restored.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to reject request: $e');
    }
  }
}
