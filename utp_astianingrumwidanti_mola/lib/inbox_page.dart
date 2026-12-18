import 'package:flutter/material.dart';
import 'email_data.dart';
import 'gmail_widgets.dart';
import 'email_detail_page.dart';
import 'account_page.dart';
import 'sampah_page.dart';

class InboxPage extends StatefulWidget {
  final VoidCallback onThemeChanged;

  const InboxPage({super.key, required this.onThemeChanged});

  @override
  State<InboxPage> createState() => _InboxPageState();
}

class _InboxPageState extends State<InboxPage> {
  void _bukaDetail(Email email) {
    setState(() {
      email.sudahDibaca = true;
    });

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EmailDetailPage(email: email)),
    );
  }

  void _bukaAkun() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AccountPage(onThemeChanged: widget.onThemeChanged),
      ),
    );
  }

  void _bukaSampah() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SampahPage(onThemeChanged: widget.onThemeChanged),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: Sidebar(
        menuAktif: 'Utama',
        onUtamaTap: () {}, 
        onSampahTap: _bukaSampah,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KolomPencarian(onAvatarTap: _bukaAkun),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                'Utama',
                style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 80),
                children: [
                  _EmailTile(email: daftarEmail[0], onTap: () => _bukaDetail(daftarEmail[0])),
                  _EmailTile(email: daftarEmail[1], onTap: () => _bukaDetail(daftarEmail[1])),
                  _EmailTile(email: daftarEmail[2], onTap: () => _bukaDetail(daftarEmail[2])),
                  _EmailTile(email: daftarEmail[3], onTap: () => _bukaDetail(daftarEmail[3])),
                  _EmailTile(email: daftarEmail[4], onTap: () => _bukaDetail(daftarEmail[4])),
                  _EmailTile(email: daftarEmail[5], onTap: () => _bukaDetail(daftarEmail[5])),
                  _EmailTile(email: daftarEmail[6], onTap: () => _bukaDetail(daftarEmail[6])),
                  _EmailTile(email: daftarEmail[7], onTap: () => _bukaDetail(daftarEmail[7])),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const TombolTulis(),
    );
  }
}

class _EmailTile extends StatelessWidget {
  final Email email;
  final VoidCallback onTap;

  const _EmailTile({required this.email, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tebal = email.sudahDibaca ? FontWeight.normal : FontWeight.bold;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 4, 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AvatarPengirim(email: email),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          email.pengirim,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16, fontWeight: tebal),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text(
                          email.waktu,
                          style: TextStyle(fontSize: 12, fontWeight: tebal),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              email.subjek,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: tebal),
                            ),
                            Text(
                              email.isi,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        tooltip: 'Bintang',
                        icon: Icon(
                          email.berbintang ? Icons.star : Icons.star_border,
                          color: email.berbintang
                              ? Colors.amber
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
