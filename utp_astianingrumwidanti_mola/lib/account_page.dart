import 'package:flutter/material.dart';
import 'email_data.dart';
import 'gmail_widgets.dart';

class AccountPage extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const AccountPage({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: 'Tutup',
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Akun Google'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(child: _KartuProfil()),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _KartuPengaturan(onThemeChanged: onThemeChanged),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      const _KartuProfil(),
                      const SizedBox(height: 16),
                      _KartuPengaturan(onThemeChanged: onThemeChanged),
                      const SizedBox(height: 24),
                      Text(
                        'Kebijakan Privasi  •  Persyaratan Layanan',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _KartuProfil extends StatelessWidget {
  const _KartuProfil();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Hero(tag: 'foto-profil', child: FotoProfil(radius: 48)),
            const SizedBox(height: 16),
            Text(
              'Halo, $namaUser!',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(emailUser, style: TextStyle(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 16),

            // tombol bergaris tepi (statis)
            InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: scheme.outline),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Kelola Akun Google Anda',
                  style: TextStyle(color: scheme.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KartuPengaturan extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const _KartuPengaturan({required this.onThemeChanged});

  Widget _itemMenu(IconData ikon, String judul) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(ikon),
            const SizedBox(width: 16),
            Text(judul, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Mode Gelap'),
            value: isDark,
            onChanged: (_) => onThemeChanged(),
          ),
          const Divider(height: 1),
          _itemMenu(Icons.person_add_alt, 'Tambahkan akun lain'),
          _itemMenu(Icons.manage_accounts_outlined, 'Kelola akun di perangkat ini'),
          const Divider(height: 1),

          const Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.cloud_outlined),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Penyimpanan', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      LinearProgressIndicator(value: 0.28),
                      SizedBox(height: 4),
                      Text(
                        '4,2 GB dari 15 GB telah digunakan',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
