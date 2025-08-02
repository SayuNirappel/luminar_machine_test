import 'package:flutter/material.dart';
import 'package:luminar_machine_test/model/chat_user.dart';
import 'package:luminar_machine_test/view/chat_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:luminar_machine_test/controller/cubit/message_cubit.dart';

class SearchScreen extends StatefulWidget {
  final List<ChatUser> users;

  const SearchScreen({super.key, required this.users});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<ChatUser> filtered = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filtered = widget.users;
  }

  void _filter(String query) {
    setState(() {
      filtered = widget.users
          .where((user) =>
              user.name.toLowerCase().contains(query.toLowerCase()) ||
              user.lastMessage.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber.shade100,
        title: TextField(
          controller: searchController,
          autofocus: true,
          onChanged: _filter,
          decoration: InputDecoration(
            hintText: 'Search...',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search),
          ),
        ),
      ),
      body: filtered.isEmpty
          ? Center(child: Text("No results found"))
          : ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final user = filtered[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user.imageUrl),
                  ),
                  title: Text(user.name,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(user.lastMessage),
                  trailing: Text(user.time),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) => MessageCubit(),
                          child: ChatScreen(user: user),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
