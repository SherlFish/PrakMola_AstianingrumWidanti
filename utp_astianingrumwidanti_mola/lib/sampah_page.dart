import 'package:flutter/material.dart';
import 'gmail_widgets.dart';
import 'account_page.dart';

class SampahPage extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const SampahPage({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Sidebar(
        menuAktif: 'Sampah',
        onUtamaTap: () => Navigator.pop(context), 
        onSampahTap: () {}, 
      ),
      body: SafeArea(
        child: Column(
          children: [
            KolomPencarian(
              onAvatarTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AccountPage(onThemeChanged: onThemeChanged),
                ),
              ),
            ),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/sampah_kosong.png',
                      width: 180,
                      height: 150,
                      fit: BoxFit.contain,
                      semanticLabel: 'Ilustrasi tempat sampah kosong',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Bagian Sampah kosong',
                      style: TextStyle(
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const TombolTulis(),
    );
  }
}
