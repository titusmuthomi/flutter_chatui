import 'package:flutter/material.dart';
import 'package:tito_chatui/models/message_model.dart';
import 'package:tito_chatui/models/user_model.dart';
import 'package:tito_chatui/shared/constants.dart';
import 'package:tito_chatui/shared/format.dart';

/// A conversation with [user]. Messages are kept in local state only.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.user});

  final User user;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  late final List<Message> _messages;

  @override
  void initState() {
    super.initState();
    // Seed with the sample messages received from this user.
    _messages = chats.where((m) => m.sender.id == widget.user.id).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _canSend => _controller.text.trim().isNotEmpty;

  void _send() {
    final String text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(Message(
        sender: currentUser,
        time: formatTime(DateTime.now()),
        text: text,
        isLiked: false,
        unread: false,
      ));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.user.name,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w500),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
                child: _messages.isEmpty
                    ? const Center(
                        child: Text(
                          'No messages yet. Say hi!',
                          style: TextStyle(color: Colors.blueGrey),
                        ),
                      )
                    : ListView.builder(
                        key: const ValueKey('message_list'),
                        reverse: true, // newest message stays at the bottom
                        padding: const EdgeInsets.all(16.0),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) => _MessageBubble(
                            message: _messages[_messages.length - 1 - index]),
                      ),
              ),
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const ValueKey('message_field'),
                  controller: _controller,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.send,
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (_) => _send(),
                  decoration: const InputDecoration.collapsed(
                      hintText: 'Send a message...'),
                ),
              ),
              IconButton(
                key: const ValueKey('send_button'),
                icon: const Icon(Icons.send),
                color: primaryColor,
                onPressed: _canSend ? _send : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.isMe;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isMe ? primaryColor : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16.0),
            topRight: const Radius.circular(16.0),
            bottomLeft: Radius.circular(isMe ? 16.0 : 2.0),
            bottomRight: Radius.circular(isMe ? 2.0 : 16.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.text,
              style: TextStyle(
                  color: isMe ? Colors.white : Colors.blueGrey,
                  fontSize: 16.0),
            ),
            const SizedBox(height: 4.0),
            Text(
              message.time,
              style: TextStyle(
                  color: isMe ? Colors.white70 : Colors.grey, fontSize: 10.0),
            ),
          ],
        ),
      ),
    );
  }
}
