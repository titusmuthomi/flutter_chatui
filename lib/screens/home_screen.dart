import 'package:flutter/material.dart';
import 'package:tito_chatui/models/message_model.dart';
import 'package:tito_chatui/shared/constants.dart';
import 'package:tito_chatui/widgets/favourite_contact.dart';

import '../widgets/category_selector.dart';
import '../widgets/recent_chats.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _searching = false;
  String _query = '';

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      _query = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              ListTile(
                leading: CircleAvatar(
                    backgroundImage: AssetImage(currentUser.imageUrl)),
                title: Text(currentUser.name),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.chat),
                title: const Text('Chats'),
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        centerTitle: true,
        title: _searching
            ? TextField(
                key: const ValueKey('search_field'),
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: const InputDecoration.collapsed(
                    hintText: 'Search chats...',
                    hintStyle: TextStyle(color: Colors.white70)),
                onChanged: (value) => setState(() => _query = value),
              )
            : const Text(
                'Chats',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ),
        actions: <Widget>[
          IconButton(
            key: const ValueKey('search_button'),
            icon: Icon(_searching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: Column(
        children: [
          const CategorySelector(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30.0),
                      topRight: Radius.circular(30.0))),
              child: Column(children: [
                const FavouriteContacts(),
                RecentChats(query: _query),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
