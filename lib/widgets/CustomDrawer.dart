import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/auth/LoginScreen.dart';
import '../screens/auth/RegisterScreen.dart';
import '../provider/AuthProvider.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          if (!auth.authenticated) {
            return ListView(
              children: [
                ListTile(
                  title: Text('Login'),
                  leading: Icon(Icons.login),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(title: 'Login Screen'),
                      ),
                    );
                  },
                ),
                ListTile(
                  title: Text('Register'),
                  leading: Icon(Icons.app_registration),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => RegisterScreen(title: 'Register'),
                      ),
                    );
                  },
                ),
              ],
            );
          } else {
            // Add more options for authenticated users if needed
            return ListView(
              children: [
                ListTile(
                  title: Text('Logout'),
                  leading: Icon(Icons.logout),
                  onTap: () {
                    auth.logout(); // Assuming this method exists
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
