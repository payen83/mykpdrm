import 'package:flutter/material.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key, required this.onAddContact});
  final Function(Map<String, String>) onAddContact;

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  void submitContact(){
    if(_formKey.currentState!.validate()){
      final contactData = {
        'name': _nameController.text,
        'phone': _phoneController.text
      };
      widget.onAddContact(contactData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Contact added successfully'),
          backgroundColor: Colors.green
        )
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Add Contact'),
      ), 
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter contact name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person)
                ),
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Please enter name';
                  }
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  hintText: 'Enter contact phone',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.call)
                ),
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Please enter phone number';
                  }
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: submitContact, 
                icon: Icon(Icons.add),
                label: Text('Add Contact', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}