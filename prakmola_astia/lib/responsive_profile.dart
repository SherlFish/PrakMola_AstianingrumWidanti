import 'package:flutter/material.dart';

class ResponsiveProfilePage extends StatelessWidget {
  // Fungsi dari main.dart untuk mengganti Light/Dark Mode.
  final VoidCallback onThemeChanged;

  const ResponsiveProfilePage({
    super.key,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    // MediaQuery membaca ukuran layar.
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Profile'),
        actions: [
          IconButton(
            onPressed: onThemeChanged,
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: Padding(
        // Layar sempit: padding 16. Layar lebar: padding 32.
        padding: EdgeInsets.all(size.width < 600 ? 16 : 32),
        // LayoutBuilder membaca ruang yang tersedia dari parent.
        child: LayoutBuilder(
          builder: (context, constraints) {
            // OrientationBuilder membaca orientasi portrait/landscape.
            return OrientationBuilder(
              builder: (context, orientation) {
                final isWide =
                    constraints.maxWidth >= 600 ||
                    orientation == Orientation.landscape;

                // SingleChildScrollView mencegah overflow di layar pendek.
                return SingleChildScrollView(
                  child: isWide
                      ? const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _ProfileHeader()),
                            SizedBox(width: 24),
                            Expanded(child: _ProfileInfo()),
                          ],
                        )
                      : const Column(
                          children: [
                            _ProfileHeader(),
                            SizedBox(height: 20),
                            _ProfileInfo(),
                          ],
                        ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// Kartu berisi avatar dan nama mahasiswa.
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              child: Icon(
                Icons.person,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Astianingrum Widanti',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Kartu berisi informasi jurusan dan universitas.
class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informasi',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Ilmu Komputer',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Universitas Lampung',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Tampilan ini menyesuaikan ruang yang tersedia.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
