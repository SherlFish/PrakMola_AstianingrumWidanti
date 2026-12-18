import 'package:flutter/material.dart';
import 'email_data.dart';

class ComposePage extends StatefulWidget {
  const ComposePage({super.key});

  @override
  State<ComposePage> createState() => _ComposePageState();
}

class _ComposePageState extends State<ComposePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _kepadaController = TextEditingController();
  final TextEditingController _subjekController = TextEditingController();
  final TextEditingController _isiController = TextEditingController();

  @override
  void dispose() {
    _kepadaController.dispose();
    _subjekController.dispose();
    _isiController.dispose();
    super.dispose();
  }

  void _kirimEmail() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
          title: const Text('Email Terkirim'),
          content: Text('Pesan untuk ${_kepadaController.text} berhasil dikirim.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext); 
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Widget _barisField(String label, Widget isian) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: isian),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: 'Tutup',
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Tulis'),
        actions: [
          IconButton(
            icon: const Icon(Icons.attach_file),
            tooltip: 'Lampirkan',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            tooltip: 'Kirim',
            onPressed: _kirimEmail,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            _barisField('Dari', const Text(emailUser)),
            const Divider(height: 1),

            _barisField(
              'Kepada',
              TextFormField(
                controller: _kepadaController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(border: InputBorder.none),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Penerima tidak boleh kosong!';
                  }
                  if (!value.contains('@')) {
                    return 'Format email tidak valid!';
                  }
                  return null;
                },
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextFormField(
                controller: _subjekController,
                decoration: const InputDecoration(
                  hintText: 'Subjek',
                  border: InputBorder.none,
                ),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextFormField(
                controller: _isiController,
                minLines: 8,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: 'Tulis email',
                  border: InputBorder.none,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Isi email tidak boleh kosong!' : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
