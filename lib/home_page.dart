import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'graphs_page.dart';
import 'ai_chat_page.dart';
import 'wallet_connect_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Color for current page highlight
    const Color selectedColor = Colors.blue;
    const Color unselectedColor = Colors.grey;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kipta Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => FirebaseAuth.instance.signOut(),
          )
        ],
      ),
      body: const Center(
        child: Text(
          "Welcome to Kipta!",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: Row(
        children: [
          // Home button - highlighted
          Expanded(
            child: Container(
              color: selectedColor,
              height: 60,
              child: const Center(
                child: Text(
                  "🏠 Home",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          // Graphs button
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const GraphsPage()));
              },
              child: Container(
                color: unselectedColor,
                height: 60,
                child: const Center(
                  child: Text(
                    "📊 Graphs",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          // AI Chat button
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AiChatPage()));
              },
              child: Container(
                color: unselectedColor,
                height: 60,
                child: const Center(
                  child: Text(
                    "🤖 AI Chat",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          // Wallet button
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const WalletConnectPage()));
              },
              child: Container(
                color: unselectedColor,
                height: 60,
                child: const Center(
                  child: Text(
                    "💰 Wallet",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          // Settings button
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsPage()));
              },
              child: Container(
                color: unselectedColor,
                height: 60,
                child: const Center(
                  child: Text(
                    "⚙️ Settings",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
