import 'package:flutter/material.dart';
import 'email_data.dart';
import 'tulis.dart';

class AvatarPengirim extends StatelessWidget {
  final Email email;
  final double radius;

  const AvatarPengirim({super.key, required this.email, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: email.warna,
      child: Text(
        email.pengirim[0].toUpperCase(),
        style: TextStyle(color: Colors.white, fontSize: radius * 0.9),
      ),
    );
  }
}

class FotoProfil extends StatelessWidget {
  final double radius;

  const FotoProfil({super.key, this.radius = 16});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        'assets/images/profile.jpg',
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        semanticLabel: 'Foto profil',
      ),
    );
  }
}

class KolomPencarian extends StatelessWidget {
  final VoidCallback onAvatarTap;

  const KolomPencarian({super.key, required this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.only(left: 4, right: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            tooltip: 'Buka menu',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          Expanded(
            child: Text(
              'Telusuri di email',
              style: TextStyle(fontSize: 16, color: scheme.onSurfaceVariant),
            ),
          ),
          GestureDetector(
            onTap: onAvatarTap,
            child: const Hero(tag: 'foto-profil', child: FotoProfil(radius: 16)),
          ),
        ],
      ),
    );
  }
}

class Sidebar extends StatelessWidget {
  final String menuAktif;
  final VoidCallback onUtamaTap;
  final VoidCallback onSampahTap;

  const Sidebar({
    super.key,
    required this.menuAktif,
    required this.onUtamaTap,
    required this.onSampahTap,
  });

  Widget _itemMenu(
    BuildContext context,
    IconData ikon,
    String judul, {
    VoidCallback? onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final terpilih = menuAktif == judul;
    const bentuk = BorderRadius.horizontal(right: Radius.circular(30));

    return Container(
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: terpilih ? scheme.primaryContainer : null,
        borderRadius: bentuk,
      ),
      child: InkWell(
        borderRadius: bentuk,
        onTap: () {
          Navigator.pop(context); 
          if (onTap != null) onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Row(
            children: [
              Icon(ikon, color: terpilih ? scheme.onPrimaryContainer : null),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  judul,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: terpilih ? FontWeight.bold : FontWeight.normal,
                    color: terpilih ? scheme.onPrimaryContainer : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 16, 16),
              child: Text(
                'Gmail',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFD93025),
                ),
              ),
            ),
            const Divider(),
            _itemMenu(context, Icons.all_inbox, 'Semua kotak masuk'),
            const Divider(),
            _itemMenu(context, Icons.inbox, 'Utama', onTap: onUtamaTap),
            _itemMenu(context, Icons.local_offer_outlined, 'Promosi'),
            _itemMenu(context, Icons.people_outline, 'Sosial'),
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 16, 8),
              child: Text('SEMUA LABEL', style: TextStyle(fontSize: 12)),
            ),
            _itemMenu(context, Icons.star_border, 'Berbintang'),
            _itemMenu(context, Icons.schedule, 'Ditunda'),
            _itemMenu(context, Icons.send_outlined, 'Terkirim'),
            _itemMenu(context, Icons.insert_drive_file_outlined, 'Draf'),
            _itemMenu(context, Icons.report_gmailerrorred, 'Spam'),
            _itemMenu(context, Icons.delete_outline, 'Sampah', onTap: onSampahTap),
            const Divider(),
            _itemMenu(context, Icons.settings_outlined, 'Setelan'),
            _itemMenu(context, Icons.help_outline, 'Bantuan & masukan'),
          ],
        ),
      ),
    );
  }
}

class TombolTulis extends StatelessWidget {
  const TombolTulis({super.key});

  void _bukaCompose(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondary) => const ComposePage(),
        transitionsBuilder: (context, animation, secondary, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Tulis email',
      button: true,
      child: GestureDetector(
        onTap: () => _bukaCompose(context),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit_outlined, color: scheme.onPrimaryContainer),
              const SizedBox(width: 12),
              Text(
                'Tulis',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
