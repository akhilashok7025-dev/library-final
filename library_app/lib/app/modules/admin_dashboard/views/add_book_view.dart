import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/book_model.dart';
import '../controllers/book_controller.dart';

class AddBookView extends StatefulWidget {
  final Book? book;
  const AddBookView({Key? key, this.book}) : super(key: key);

  @override
  State<AddBookView> createState() => _AddBookViewState();
}

class _AddBookViewState extends State<AddBookView> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _isbnController = TextEditingController();
  final _qtyController = TextEditingController();
  final _categories = ['Fiction', 'Non-Fiction', 'Science', 'History', 'Technology', 'Arts', 'Biography', 'General'];
  String _selectedCategory = 'General';

  final BookController controller = Get.find<BookController>();

  @override
  void initState() {
    super.initState();
    if (widget.book != null) {
      _titleController.text = widget.book!.title;
      _authorController.text = widget.book!.author;
      _isbnController.text = widget.book!.isbn;
      _qtyController.text = widget.book!.quantity.toString();
      _selectedCategory = _categories.contains(widget.book!.category) ? widget.book!.category : 'General';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.book != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Book' : 'Add Book')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _authorController,
                decoration: const InputDecoration(labelText: 'Author'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
               const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _isbnController,
                decoration: const InputDecoration(labelText: 'ISBN'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _qtyController,
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final int qty = int.parse(_qtyController.text);
                     // If adding, available = quantity initially
                     // If editing, logic might need adjustment but assuming simple update for now
                     // Correct logic: available should change by the delta of quantity change, or reset if simple (for now let's keep it simple)
                     // Better: calculate available based on current available + (new qty - old qty)
                    int available = qty;
                    if(isEditing) {
                        available = widget.book!.available + (qty - widget.book!.quantity);
                    }

                    final book = Book(
                      id: widget.book?.id,
                      title: _titleController.text,
                      author: _authorController.text,
                      isbn: _isbnController.text,
                      quantity: qty,
                      available: available < 0 ? 0 : available,
                      category: _selectedCategory,
                    );

                    if (isEditing) {
                      controller.updateBook(book);
                    } else {
                      controller.addBook(book);
                    }
                  }
                },
                child: Text(isEditing ? 'Update' : 'Add'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
