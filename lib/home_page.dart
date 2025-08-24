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
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: const Text("📊 View Graphs & Charts"),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const GraphsPage())),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                child: const Text("🤖 Chat with AI (Coming Soon)"),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const AiChatPage())),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                child: const Text("💰 Connect bKash/Nagad"),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const WalletConnectPage())),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                child: const Text("⚙️ Settings"),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const SettingsPage())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
