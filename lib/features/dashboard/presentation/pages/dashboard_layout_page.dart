import 'package:firebase_crud/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';

class DashboardLayoutPage extends StatefulWidget {
  const DashboardLayoutPage({super.key});

  @override
  State<DashboardLayoutPage> createState() => _DashboardLayoutPageState();
}

class _DashboardLayoutPageState extends State<DashboardLayoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 82,
        leading: GestureDetector(
          onTap: () {
            Navigator.push(context, ProfilePage.route());
          },
          child: Container(
            margin: const EdgeInsets.only(left: 16, top: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  blurRadius: 2,
                  color:
                      Theme.of(context).colorScheme.surfaceDim.withOpacity(0.3),
                )
              ],
            ),
            child: SizedBox(
              height: 48,
              child: ClipOval(
                child: Image.network('https://avatar.iran.liara.run/public'),
              ),
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(top: 12, right: 8),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                size: 28,
              ),
            ),
          )
        ],
      ),
      body: Center(child: const Text("Dashboard")),
    );
  }
}
