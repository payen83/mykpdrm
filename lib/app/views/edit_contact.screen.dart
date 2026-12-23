import 'package:flutter/material.dart';

class EditContactScreen extends StatefulWidget {
  const EditContactScreen({
    super.key,
    required this.contact,
    required this.contactIndex,
    required this.onEditContact,
    required this.onDeleteContact
  });

  final Function(int, Map<String, String>) onEditContact;
  final Function(int) onDeleteContact;

  final int contactIndex;
  final Map<String, String> contact;  

  @override
  State<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState extends State<EditContactScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState(){
    super.initState();
    _nameController = TextEditingController(text: widget.contact['name']);
    _phoneController = TextEditingController(text: widget.contact['phone']);
  }

  @override
  void dispose(){
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void submitForm(){
    if(_formKey.currentState!.validate()){
      final contactData = {
        'name': _nameController.text.trim(),
        'phone': _phoneController.text.trim()
      };
      widget.onEditContact(widget.contactIndex, contactData);
      Navigator.pop(context);
    }
  }

  void deleteContact(){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contact ${widget.contact['name']} deleted successfully'),
        backgroundColor: Colors.red,
      )
    );
    widget.onDeleteContact(widget.contactIndex);
    Navigator.pop(context);
  }

  void showDeleteConfirmation(){
    showDialog(
      context: context, 
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Contact'),
          content: Text('Are you sure you want to delete ${widget.contact['name']}?'),
          actions: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('Cancel')),
            TextButton(
              onPressed: (){
                Navigator.pop(context);
                deleteContact();
              }, 
              style: TextButton.styleFrom(foregroundColor: Colors.red),              
              child: Text('Delete'), 
            )
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Edit Contact'),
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
                onPressed: (){
                  submitForm();
                }, 
                icon: Icon(Icons.add),
                label: Text('Edit Contact', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: (){
                  showDeleteConfirmation();
                }, 
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  foregroundColor: Colors.red
                ),
                child: Text('Delete Contact')
              )
            ],
          ),
        ),
      ),
    );
  }
}