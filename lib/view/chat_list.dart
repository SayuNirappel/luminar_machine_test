import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:luminar_machine_test/controller/cubit/message_cubit.dart';
import 'package:luminar_machine_test/model/chat_details.dart';
import 'package:luminar_machine_test/view/chat_screen.dart';
import 'package:luminar_machine_test/view/search_screen.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber.shade100,
          title: Text("My Chat"),
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SearchScreen(users: users),
                  ),
                );
              },
            ),
            SizedBox(width: 20),
          ],
        ),
        body: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading:
                    CircleAvatar(backgroundImage: NetworkImage(user.imageUrl)),
                title: Text(
                  user.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(user.lastMessage),
                trailing: Text("10:30 PM"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BlocProvider(
                        create: (_) => MessageCubit(),
                        child: ChatScreen(user: user),
                      ),
                    ),
                  );
                },
              );
            }));
  }
}
