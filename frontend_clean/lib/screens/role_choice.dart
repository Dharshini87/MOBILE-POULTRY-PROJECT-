import 'package:flutter/material.dart';
import 'login_screen.dart';

class RoleChoiceScreen extends StatelessWidget {
  const RoleChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = ['User', 'Farmer', 'Retailer', 'Transporter'];

    return Scaffold(
      // no appBar so gradient is full-screen
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF42A5F5), Color(0xFF7E57C2)], // blue -> purple
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 28),
              const Icon(Icons.pets, size: 72, color: Colors.white),
              const SizedBox(height: 8),
              const Text(
                "Mobile Poultry Tracking",
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: ListView.separated(
                        itemCount: roles.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final r = roles[index];
                          return ListTile(
                            leading: Icon(
                              _iconForRole(r),
                              color: const Color(0xFF42A5F5),
                            ),
                            title: Text(r, style: const TextStyle(fontWeight: FontWeight.w600)),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                            onTap: () {
                              // pass role to login screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => LoginScreen(role: r, selectedRole: '',)),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForRole(String r) {
    switch (r.toLowerCase()) {
      case 'farmer':
        return Icons.agriculture;
      case 'retailer':
        return Icons.store;
      case 'transporter':
        return Icons.local_shipping;
      default:
        return Icons.person;
    }
  }
}
