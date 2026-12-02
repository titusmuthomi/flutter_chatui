import 'package:flutter/material.dart';
import 'package:tito_chatui/shared/constants.dart';

import '../models/message_model.dart';
import '../screens/chat_screen.dart';

class RecentChats extends StatelessWidget {
  const RecentChats({super.key, this.query = ''});

  /// Case-insensitive filter on sender name or message text.
  final String query;

  @override
  Widget build(BuildContext context) {
    final String q = query.trim().toLowerCase();
    // Keep original indices so tile keys stay stable while filtering.
    final List<int> visible = [
      for (int i = 0; i < chats.length; i++)
        if (q.isEmpty ||
            chats[i].sender.name.toLowerCase().contains(q) ||
            chats[i].text.toLowerCase().contains(q))
          i
    ];
    return Expanded(
      child: Container(
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0))),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
            child: visible.isEmpty
                ? const Center(
                    child: Text('No chats found',
                        style: TextStyle(color: Colors.blueGrey)))
                : ListView.builder(
                itemCount: visible.length,
                itemBuilder: (BuildContext context, position) {
                  final int index = visible[position];
                  final Message chat = chats[index];
                  return GestureDetector(
                    key: ValueKey('chat_$index'),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => ChatScreen(user: chat.sender))),
                    child: Container(
                    margin: const EdgeInsets.only(
                        top: 5.0, bottom: 5.0, right: 20.0),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 10.0),
                    decoration: BoxDecoration(
                        color: chat.unread ? accentColor : Colors.white,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(30.0),
                            bottomRight: Radius.circular(30.0))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 35.0,
                              backgroundImage: AssetImage(chat.sender.imageUrl),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.03,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chat.sender.name,
                                  style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.55,
                                  child: Text(
                                    chat.text,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        color: Colors.blueGrey, fontSize: 18.0),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              chat.time,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 10.0),
                            ),
                            const SizedBox(
                              height: 10.0,
                            ),
                            chat.unread == true
                                ? Container(
                                    decoration: const BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.all(
                                            Radius.elliptical(10.0, 10.0))),
                                    child: const Padding(
                                      padding: EdgeInsets.all(6.0),
                                      child: Text(
                                        'New',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10.0),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        )
                      ],
                    ),
                  ));
                }),
          )),
    );
  }
}
