import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final String otherUserId;
  final String otherUserName;

  const ChatPage({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];

  String conversationState = "start";
  String selectedItem = "";

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      _addBotMessage("👋 Hii, welcome to Smart Poultry!");
    });
  }

  void _addUserMessage(String text) {
    setState(() {
      _messages.add({
        "sender": "me",
        "text": text,
        "time": _formattedTime(),
      });
    });
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.add({
        "sender": "bot",
        "text": text,
        "time": _formattedTime(),
      });
    });
  }

  String _formattedTime() {
    final now = DateTime.now();
    return "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
  }

  void sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    _addUserMessage(text);
    _controller.clear();

    Future.delayed(const Duration(milliseconds: 800), () {
      _handleConversation(text.toLowerCase());
    });
  }

  void _handleConversation(String input) {
    switch (conversationState) {
      case "start":
        if (input.contains("order")) {
          _addBotMessage("🛒 What would you like to order? Chicken 🐓 or Eggs 🥚?");
          conversationState = "ask_item";
        } else {
          _addBotMessage("Please say 'I want to order' to begin.");
        }
        break;

      case "ask_item":
        if (input.contains("chicken")) {
          selectedItem = "chicken";
          _addBotMessage("🐓 Chicken is available. How many kg do you want?");
          conversationState = "ask_quantity";
        } else if (input.contains("egg")) {
          selectedItem = "eggs";
          _addBotMessage("🥚 Eggs are available. How many dozens do you want?");
          conversationState = "ask_quantity";
        } else {
          _addBotMessage("I can only take orders for Chicken 🐓 or Eggs 🥚.");
        }
        break;

      case "ask_quantity":
        if (selectedItem == "chicken") {
          _addBotMessage("✅ Order confirmed: $input of chicken. Thank you 🙏");
          conversationState = "done";
        } else if (selectedItem == "eggs") {
          _addBotMessage("✅ Order confirmed: $input eggs. Thank you 🙏");
          conversationState = "done";
        }
        break;

      case "done":
        _addBotMessage("🎉 Conversation ended. Type 'I want to order' to start again.");
        conversationState = "start";
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.green),
            ),
            const SizedBox(width: 8),
            Text(widget.otherUserName,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isMe = msg["sender"] == "me";
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isMe
                          ? const Color(0xFFDCF8C6)
                          : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft:
                            isMe ? const Radius.circular(16) : Radius.zero,
                        bottomRight:
                            isMe ? Radius.zero : const Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg["text"],
                          style: const TextStyle(fontSize: 15),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Text(
                            msg["time"],
                            style: TextStyle(
                                fontSize: 10, color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey, width: 0.2),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF075E54)),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
