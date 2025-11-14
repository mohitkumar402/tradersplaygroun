import 'package:flutter/material.dart';
import 'dart:math';

// 🚀 Ultra Advanced Notification Center
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Map<String, dynamic>> userNotifications = [
    {
      "title": "Portfolio Goal Reached",
      "message": "Your portfolio exceeded ₹5,00,000 🎯",
      "time": "2 hours ago",
      "icon": Icons.celebration
    },
    {
      "title": "Reminder Set",
      "message": "Check NVDA earnings call tomorrow at 6 PM.",
      "time": "Yesterday",
      "icon": Icons.alarm
    }
  ];

  List<Map<String, dynamic>> marketNotifications = [
    {
      "title": "🔥 Hot Pick Alert",
      "message": "TSLA expected to rally 4.5% tomorrow — analysts bullish.",
      "tag": "Buy Suggestion",
      "color": Colors.greenAccent,
    },
    {
      "title": "📈 IPO Coming Soon",
      "message": "Zepto Tech IPO launching next week — Pre-register now!",
      "tag": "Upcoming IPO",
      "color": Colors.orangeAccent,
    },
    {
      "title": "💎 undervalued Stock",
      "message": "BAJAJ Finserv showing strong fundamentals, PE under 20.",
      "tag": "Value Pick",
      "color": Colors.blueAccent,
    },
  ];

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  void _addForecastDialog() {
    final titleController = TextEditingController();
    final messageController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: const Color(0xFF11111A),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Create Future Forecast",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Title",
                    labelStyle: const TextStyle(color: Colors.white70),
                    focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.blueAccent, width: 1.5),
                        borderRadius: BorderRadius.circular(12)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: messageController,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Message / Forecast Details",
                    labelStyle: const TextStyle(color: Colors.white70),
                    focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.blueAccent, width: 1.5),
                        borderRadius: BorderRadius.circular(12)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                    setState(() {
                      userNotifications.insert(0, {
                        "title": titleController.text,
                        "message": messageController.text,
                        "time": "Forecast Set • ${DateTime.now().hour}:${DateTime.now().minute}",
                        "icon": Icons.schedule
                      });
                    });
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.save),
                  label: const Text("Save Forecast"),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _internalNotifications() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: userNotifications.length,
      itemBuilder: (context, index) {
        final notif = userNotifications[index];
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
                colors: [Color(0xFF2B2B40), Color(0xFF1E1E2E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
            boxShadow: [
              BoxShadow(
                color: Colors.blueAccent.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 1,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            leading: Icon(notif["icon"], color: Colors.blueAccent, size: 30),
            title: Text(notif["title"],
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: Text(
              notif["message"],
              style: const TextStyle(color: Colors.white70),
            ),
            trailing: Text(
              notif["time"],
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ),
        );
      },
    );
  }

  Widget _marketNotifications() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: marketNotifications.length,
      itemBuilder: (context, index) {
        final market = marketNotifications[index];
        return NeonHoverCard(market: market);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [Color(0xFF0D0D1A), Color(0xFF1A1A2E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Notifications Center"),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.blueAccent,
            tabs: const [
              Tab(icon: Icon(Icons.person), text: "Internal Notifications"),
              Tab(icon: Icon(Icons.public), text: "Market Notifications"),
            ],
          ),
        ),
        floatingActionButton: _tabController.index == 0
            ? FloatingActionButton.extended(
                backgroundColor: Colors.blueAccent,
                onPressed: _addForecastDialog,
                label: const Text("Create Forecast"),
                icon: const Icon(Icons.add_alert),
              )
            : null,
        body: TabBarView(
          controller: _tabController,
          children: [_internalNotifications(), _marketNotifications()],
        ),
      ),
    );
  }
}

// ⚡️ Neon hover-like card with glowing shimmer
class NeonHoverCard extends StatefulWidget {
  final Map<String, dynamic> market;
  const NeonHoverCard({super.key, required this.market});

  @override
  State<NeonHoverCard> createState() => _NeonHoverCardState();
}

class _NeonHoverCardState extends State<NeonHoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: _hover
                ? [widget.market['color'].withOpacity(0.3), Colors.black]
                : [const Color(0xFF1B1B2F), const Color(0xFF12121E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: widget.market['color'].withOpacity(0.8),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
              : [],
          border: Border.all(
              color: widget.market['color'].withOpacity(0.5), width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.market['title'],
                style: TextStyle(
                    color: widget.market['color'],
                    fontWeight: FontWeight.bold,
                    fontSize: 18)),
            const SizedBox(height: 6),
            Text(widget.market['message'],
                style: const TextStyle(color: Colors.white70, fontSize: 15)),
            const SizedBox(height: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  color: widget.market['color'].withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8)),
              child: Text(widget.market['tag'],
                  style: TextStyle(
                      color: widget.market['color'],
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}
