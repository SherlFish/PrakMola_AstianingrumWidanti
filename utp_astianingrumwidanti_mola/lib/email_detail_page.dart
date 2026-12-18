import 'package:flutter/material.dart';
import 'email_data.dart';
import 'gmail_widgets.dart';

class EmailDetailPage extends StatelessWidget {
  final Email email;

  const EmailDetailPage({super.key, required this.email});

  Widget _tombolGaris(BuildContext context, IconData ikon, String label) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: scheme.outline),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, size: 18, color: scheme.primary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label, style: TextStyle(color: scheme.primary)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.archive_outlined),
            tooltip: 'Arsipkan',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Hapus',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.mark_email_unread_outlined),
            tooltip: 'Tandai belum dibaca',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            tooltip: 'Lainnya',
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  email.subjek,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              IconButton(
                tooltip: 'Bintang',
                onPressed: () {},
                icon: Icon(
                  email.berbintang ? Icons.star : Icons.star_border,
                  color: email.berbintang ? Colors.amber : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Kotak Masuk', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              AvatarPengirim(email: email),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            email.pengirim,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          email.waktu,
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'kepada saya',
                      style: TextStyle(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.reply),
                tooltip: 'Balas',
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 24),

          Text(
            email.isi,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(child: _tombolGaris(context, Icons.reply, 'Balas')),
              const SizedBox(width: 8),
              Expanded(child: _tombolGaris(context, Icons.reply_all, 'Balas semua')),
              const SizedBox(width: 8),
              Expanded(child: _tombolGaris(context, Icons.forward, 'Teruskan')),
            ],
          ),
        ],
      ),
    );
  }
}
