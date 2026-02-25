import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/book_model.dart';
import '../../admin_dashboard/views/add_book_view.dart'; // For Admin edit if needed, or just remove if not used

class SearchController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // All books from DB
  final RxList<Book> _allBooks = <Book>[].obs;
  
  // Filtered books to display
  final RxList<Book> filteredBooks = <Book>[].obs;

  // Search State
  final searchText = ''.obs;
  final selectedCategory = 'All'.obs;
  final showAvailableOnly = false.obs;

  // Categories (Match AddBookView + 'All')
  final categories = ['All', 'Fiction', 'Non-Fiction', 'Science', 'History', 'Technology', 'Arts', 'Biography', 'General'];

  @override
  void onInit() {
    super.onInit();
    // Fetch all books initially
    _allBooks.bindStream(_streamBooks());
    
    // Listen to changes for filtering
    ever(_allBooks, (_) => _applyFilters());
    debounce(searchText, (_) => _applyFilters(), time: const Duration(milliseconds: 300));
    ever(selectedCategory, (_) => _applyFilters());
    ever(showAvailableOnly, (_) => _applyFilters());
  }

  Stream<List<Book>> _streamBooks() {
    return _firestore.collection('books').snapshots().map((query) {
      return query.docs.map((doc) => Book.fromMap(doc.data(), doc.id)).toList();
    });
  }

  void _applyFilters() {
    var result = _allBooks.toList();

    // 1. Text Search
    if (searchText.value.isNotEmpty) {
      final query = searchText.value.toLowerCase();
      result = result.where((book) {
        return book.title.toLowerCase().contains(query) || 
               book.author.toLowerCase().contains(query);
      }).toList();
    }

    // 2. Category Filter
    if (selectedCategory.value != 'All') {
      result = result.where((book) => book.category == selectedCategory.value).toList();
    }

    // 3. Availability Filter
    if (showAvailableOnly.value) {
      result = result.where((book) => book.available > 0).toList();
    }

    filteredBooks.assignAll(result);
  }

  void updateSearchQuery(String query) {
    searchText.value = query;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void toggleAvailability(bool? value) {
    showAvailableOnly.value = value ?? false;
  }
}
