import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  static route() =>
      MaterialPageRoute(builder: (context) => const ProfilePage());

  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).padding.top + kToolbarHeight);
    final w = MediaQuery.of(context).size.width;

    final userCredentials = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(),
      body: SizedBox(
        height: h,
        width: w,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 48),
              SizedBox(
                height: 154,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: DottedBorder(
                        strokeWidth: 2.5,
                        dashPattern: const [24, 4],
                        color: Theme.of(context)
                            .colorScheme
                            .onSecondary
                            .withOpacity(0.3),
                        borderType: BorderType.Circle,
                        padding: const EdgeInsets.all(6.2),
                        child: Container(
                          height: 108,
                          width: 108,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                          child: Image.network(userCredentials?.photoURL ??
                              'https://avatar.iran.liara.run/public'),
                        ),
                      ),
                    ),
                    Align(
                      alignment: const AlignmentDirectional(0, 1.1),
                      child: Container(
                        padding: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                            iconSize: 20,
                            style: IconButton.styleFrom(
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              foregroundColor:
                                  Theme.of(context).colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color:
                                        Theme.of(context).colorScheme.outline,
                                  ),
                                  borderRadius: BorderRadius.circular(24.0)),
                            ),
                            onPressed: () {},
                            icon: const Icon(
                              FluentIcons.edit_16_regular,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                userCredentials?.displayName.toString() ?? "",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                userCredentials?.email.toString() ?? "",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.surfaceDim,
                ),
              ),
              const SizedBox(height: 64),
              ListTile(
                leading: Icon(
                  FluentIcons.delete_16_regular,
                  color: Theme.of(context).colorScheme.error,
                ),
                title: Text("Delete user data"),
                titleTextStyle: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.4,
                ),
              ),
              Divider(
                height: 1,
                color: Theme.of(context).colorScheme.outline,
              ),
              ListTile(
                leading: Icon(Icons.logout_rounded),
                title: Text("Logout"),
                titleTextStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
