import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ChatSupport extends StatefulWidget {
  const ChatSupport({super.key});

  @override
  State<ChatSupport> createState() => _ChatSupportState();
}

class _ChatSupportState extends State<ChatSupport> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      // user message
      _messages.add({"role": "user", "text": text});
    });

    _controller.clear();

    // dummy bot reply
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _messages.add({"role": "bot", "text": _dummyReply(text)});
      });
    });
  }

  String _dummyReply(String userText) {
    // simple hardcoded replies
    if (userText.toLowerCase().contains("password")) {
      return "You can reset your password by going to Settings > Account > Reset Password.";
    } else if (userText.toLowerCase().contains("booking")) {
      return "You can track your Booking order in the Transaction section of your account.";
    } else if (userText.toLowerCase().contains("support")) {
      return "You can contact support via email at support@example.com.";
    }
    return "Sorry, I didn’t understand. Please try asking about password, booking, or support.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Chat Support"),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Visibility(
                  visible: _messages.isNotEmpty,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: ListView.builder(
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final msg = _messages[index];
                        final isUser = msg["role"] == "user";
                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 8,
                            ),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? Colors.deepOrangeAccent
                                  : Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              msg["text"]!,
                              style: TextStyle(
                                color: isUser ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: _messages.isEmpty,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 350,
                        child: Lottie.network(
                          'https://lottie.host/70efe4b6-5c88-4349-87f6-01545db55e51/cYXN1JxdaC.json',
                        ),
                      ),
                      Text(
                        "Hello! How can we help you?",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Our support team is here to assist you with any questions or concerns you may have. Please feel free to reach out to us at any time, and we will do our best to provide you with the help you need.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "FAQ",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: Colors.deepOrangeAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () =>
                            _sendMessage("How can I reset my password?"),
                        child: Text("1. How can I reset my password?"),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: Colors.deepOrangeAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () {},
                        child: Text("2. Where can I find my booking history?"),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: Colors.deepOrangeAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () {},
                        child: Text("3. Where can I call to CS?"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16),
          child: SizedBox(
            height: 50,
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Type your message...",
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                suffixIcon: Icon(
                  Icons.send,
                  size: 20,
                  color: Colors.deepOrangeAccent,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onSubmitted: (value) => _sendMessage(_controller.text),
            ),
          ),
        ),
      ),
    );
  }
}
