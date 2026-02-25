import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/member_model.dart';
import '../controllers/member_controller.dart';

class AddMemberView extends StatefulWidget {
  final Member? member;
  const AddMemberView({Key? key, this.member}) : super(key: key);

  @override
  State<AddMemberView> createState() => _AddMemberViewState();
}

class _AddMemberViewState extends State<AddMemberView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  final MemberController controller = Get.find<MemberController>();

  @override
  void initState() {
    super.initState();
    if (widget.member != null) {
      _nameController.text = widget.member!.name;
      _emailController.text = widget.member!.email;
      _phoneController.text = widget.member!.phone;
    }
  }

  @override
  Widget build(BuildContext context) {
     final isEditing = widget.member != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Member' : 'Add Member')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final member = Member(
                      id: widget.member?.id,
                      name: _nameController.text,
                      email: _emailController.text,
                      phone: _phoneController.text,
                      active: widget.member?.active ?? true,
                    );
                     if (isEditing) {
                      controller.updateMember(member);
                    } else {
                      controller.addMember(member);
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
