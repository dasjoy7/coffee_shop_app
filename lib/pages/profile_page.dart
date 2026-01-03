import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../auth/sign_in_page.dart';
import '../widgets/bottom_nav.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 3),
      appBar: AppBar(title: const Text('Profile')),
      body: Column(
        children: [
          Text('Email: ${user?.email}'),
          ElevatedButton(
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const SignInPage()),
                (_) => false,
              );
            },
            child: const Text('Logout'),
          )
        ],
      ),
    );
  }
}
