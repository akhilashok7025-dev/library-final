import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  String? id;
  String bookId;
  String bookTitle;
  String memberId;
  String memberName;
  DateTime issueDate;
  DateTime? returnDate;
  String status; // "Reserved", "Issued", "Returned"
  bool isReturned; // Kept for backward compatibility

  TransactionModel({
    this.id,
    required this.bookId,
    required this.bookTitle,
    required this.memberId,
    required this.memberName,
    required this.issueDate,
    this.returnDate,
    this.isReturned = false,
    this.status = 'Issued', 
  });

  Map<String, dynamic> toMap() {
    return {
      'bookId': bookId,
      'bookTitle': bookTitle,
      'memberId': memberId,
      'memberName': memberName,
      'issueDate': Timestamp.fromDate(issueDate),
      'returnDate': returnDate != null ? Timestamp.fromDate(returnDate!) : null,
      'isReturned': isReturned,
      'status': status,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map, String id) {
    // Backward compatibility logic
    bool isReturned = map['isReturned'] ?? false;
    String status = map['status'] ?? (isReturned ? 'Returned' : 'Issued');
    
    return TransactionModel(
      id: id,
      bookId: map['bookId'] ?? '',
      bookTitle: map['bookTitle'] ?? '',
      memberId: map['memberId'] ?? '',
      memberName: map['memberName'] ?? '',
      issueDate: (map['issueDate'] as Timestamp).toDate(),
      returnDate: map['returnDate'] != null ? (map['returnDate'] as Timestamp).toDate() : null,
      isReturned: isReturned,
      status: status,
    );
  }
}
