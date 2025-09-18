import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 40,
              
              backgroundImage: null,
              child: Icon(Icons.person, size: 40),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Joy Melvin Ginting', style: t.titleLarge),
                const SizedBox(height: 4),
                Row(
                  children: const [
                    Icon(Icons.location_on, size: 16),
                    SizedBox(width: 4),
                    Text('Medan'),
                  ],
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Info tambahan
        Card(
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: const [
                _InfoRow(icon: Icons.email, label: 'Email', value: 'zoymelvin04@gmail.com'),
                _InfoRow(icon: Icons.phone, label: 'Telepon', value: '+6282276716417'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(label, style: t.bodyMedium),
          const Spacer(),
          Text(value, style: t.bodySmall),
        ],
      ),
    );
  }
}
