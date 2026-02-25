import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/circulation_controller.dart';
import '../../../data/models/book_model.dart';
import '../../../data/models/member_model.dart';

class IssueBookView extends GetView<CirculationController> {
  const IssueBookView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Issue Book')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() {
                 if (controller.availableBooks.isEmpty) return const Text("No books available");
                 return DropdownButtonFormField<Book>(
                  decoration: const InputDecoration(labelText: 'Select Book'),
                  items: controller.availableBooks.map((book) {
                    return DropdownMenuItem(
                      value: book,
                      child: Text("${book.title} (Available: ${book.available})"),
                    );
                  }).toList(),
                  onChanged: (val) => controller.selectedBook.value = val,
                  value: controller.selectedBook.value,
                );
            }),
            const SizedBox(height: 20),
            Obx(() {
                 if (controller.activeMembers.isEmpty) return const Text("No active members");
                 return DropdownButtonFormField<Member>(
                  decoration: const InputDecoration(labelText: 'Select Member'),
                  items: controller.activeMembers.map((member) {
                    return DropdownMenuItem(
                      value: member,
                      child: Text(member.name),
                    );
                  }).toList(),
                  onChanged: (val) => controller.selectedMember.value = val,
                  value: controller.selectedMember.value,
                );
            }),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => controller.issueBook(),
              child: const Text('Issue Book'),
            ),
          ],
        ),
      ),
    );
  }
}
