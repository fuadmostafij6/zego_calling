import 'dart:math';
import 'package:flutter/material.dart';
import 'calling.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zego Calling',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _joinRoomController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userNameController.dispose();
    _joinRoomController.dispose();
    super.dispose();
  }

  String _generateUserId() {
    final int ms = DateTime.now().millisecondsSinceEpoch;
    final int rand = Random().nextInt(900000) + 100000; // 6-digit random
    return 'user_${ms}_$rand';
  }

  String _generateRoomId() {
    final int rand = 100000 + Random().nextInt(900000); // 6-digit room code
    return rand.toString();
  }

  void _navigateToCall({required String roomId}) {
    final String userName = _userNameController.text.trim();
    if (userName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your username')),
      );
      return;
    }

    final String userId = _generateUserId();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CallPage(
          callID: roomId,
          userName: userName,
          userId: userId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('One-to-One Call'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Create'),
            Tab(text: 'Join'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Create Tab
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _userNameController,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final String roomId = _generateRoomId();
                    _navigateToCall(roomId: roomId);
                  },
                  child: const Text('Create Room & Start Call'),
                ),
              ],
            ),
          ),
          // Join Tab
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _userNameController,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _joinRoomController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Room ID',
                    hintText: 'Enter 6-digit room code',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final String roomId = _joinRoomController.text.trim();
                    if (roomId.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a room ID')),
                      );
                      return;
                    }
                    _navigateToCall(roomId: roomId);
                  },
                  child: const Text('Join Room'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
