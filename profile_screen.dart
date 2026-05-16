import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'theme_logic.dart';
import 'counter_logic.dart';
import 'favorites_logic.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildProfileHeader(context),
                const SizedBox(height: 24),
                _buildStats(context),
                const SizedBox(height: 24),
                _buildSettings(context),
                const SizedBox(height: 24),
                _buildMenuItems(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.person,
            size: 50,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Guest User",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          "guest@example.com",
          style: TextStyle(color: Colors.grey.shade600),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Edit profile coming soon!")),
            );
          },
          icon: const Icon(Icons.edit),
          label: const Text("Edit Profile"),
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context) {
    final favCount = context.watch<FavoritesLogic>().favorites.length;

    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const FaIcon(FontAwesomeIcons.heart,
                      color: Colors.red, size: 24),
                  const SizedBox(height: 8),
                  Text(
                    "$favCount",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Text("Favorites"),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const FaIcon(FontAwesomeIcons.cartShopping,
                      color: Colors.blue, size: 24),
                  const SizedBox(height: 8),
                  Text(
                    "0",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Text("Orders"),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const FaIcon(FontAwesomeIcons.star,
                      color: Colors.amber, size: 24),
                  const SizedBox(height: 8),
                  Text(
                    "0",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Text("Reviews"),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettings(BuildContext context) {
    bool dark = context.watch<ThemeLogic>().dark;
    int fontSize = context.watch<CounterLogic>().counter;

    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: Icon(dark ? Icons.dark_mode : Icons.light_mode),
            title: const Text("Dark Mode"),
            value: dark,
            onChanged: (_) {
              context.read<ThemeLogic>().toggleDark();
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.text_fields),
            title: const Text("Font Size"),
            subtitle: Text("Adjustment: $fontSize"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    context.read<CounterLogic>().decrease();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    context.read<CounterLogic>().increase();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.clockRotateLeft, size: 20),
            title: const Text("Order History"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Coming soon!")),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.bell, size: 20),
            title: const Text("Notifications"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Coming soon!")),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.shield, size: 20),
            title: const Text("Privacy Policy"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Coming soon!")),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.rightFromBracket, size: 20),
            title: const Text("Log Out"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Login feature coming soon!")),
              );
            },
          ),
        ],
      ),
    );
  }
}
