import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mykpdrm/app/views/add_contact.screen.dart';
import 'package:mykpdrm/app/views/edit_contact.screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  late SharedPreferences prefs;
  String imgUrl = 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png';
  final List contacts = [
    {
      'name': 'John Doe',
      'phone': '01922304934'
    },
    {
      'name': 'Jane Smith',
      'phone': '011114098902'
    },
    {
      'name': 'Daud Ahmad',
      'phone': '01877639290'
    }
  ];

  @override
  void initState(){
    super.initState();
    initPrefs();
  }

  Future<void> saveContacts() async{
    final List<Map<String, dynamic>> toEncode = 
      contacts.map((contact) => Map<String, dynamic>.from(contact)).toList();
    await prefs.setString('CONTACTS', jsonEncode(toEncode));
  }

  void addNewContact(Map<String, String> contactData){
    setState(() {
      contacts.add(contactData);
    });
    saveContacts();
  }

  void editContact(int index, Map<String, String> contactData){
    setState(() {
      contacts[index] = contactData;
    });
    saveContacts();
  }

  void deleteContact(int index){
    setState(() {
      contacts.removeAt(index);
    });
    saveContacts();
  }

  Future<void> initPrefs() async{
    prefs = await SharedPreferences.getInstance();
    loadContacts();
  }

  Future<void> loadContacts() async{
    final String? contactsJson = prefs.getString('CONTACTS');
    if(contactsJson != null){
      final List<dynamic> decoded = jsonDecode(contactsJson);
      setState(() {
        contacts.clear();
        contacts.addAll(decoded.map((item) => Map<String, String>.from(item)));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Contact List'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
                child: Image.network(imgUrl, 
                width: 40, 
                height: 40, 
                fit: BoxFit.cover
              ),
            ),
            title: Text(contact['name'], style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(contact['phone']),
            trailing: IconButton(
              onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => EditContactScreen(
                      contact: contact, 
                      contactIndex: index,
                      onEditContact: editContact,
                      onDeleteContact: deleteContact,
                    )
                    )
                  );
              }, 
              icon: Icon(Icons.edit)
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
            Navigator.push(context, 
            MaterialPageRoute(builder: (context) => AddContact(onAddContact: addNewContact))
          );
        },
        shape: CircleBorder(),
        child: Icon(Icons.add),
      ),
    );
  }
}