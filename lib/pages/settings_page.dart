import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;

    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        const SizedBox(height: 6),
        _SectionHeader(title: 'Tampilan'),
        SwitchListTile(
          title: const Text('Dark Mode'),
          subtitle: const Text('Alihkan tema terang/gelap'),
          value: themeMode == ThemeMode.dark,
          onChanged: (_) => context.read<ThemeCubit>().toggle(), // hanya ini yang aktif
          secondary: const Icon(Icons.dark_mode),
        ),
        const Divider(),

        _SectionHeader(title: 'Preferensi'),
        ListTile(
          leading: const Icon(Icons.translate),
          title: const Text('Bahasa'),
          subtitle: const Text('Indonesia'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.notifications),
          title: const Text('Notifikasi'),
          subtitle: const Text('Ringkas'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.lock),
          title: const Text('Privasi'),
          onTap: () {},
        ),
        const Divider(),

        _SectionHeader(title: 'Tentang'),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('Versi Aplikasi'),
          subtitle: Text('1.0.0'),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
