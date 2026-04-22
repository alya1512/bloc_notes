import 'package:flutter/material.dart';
import '../models/note.dart';

class CreateNotePage extends StatefulWidget {
  final Note? note;
  const CreateNotePage({super.key, this.note});

  @override
  State<CreateNotePage> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  final _titreController = TextEditingController();
  final _contenuController = TextEditingController();
  String _couleurChoisie = 'FFE082';

  final List<String> _couleurs = [
    'FFE082', 'EF9A9A', 'A5D6A7',
    '90CAF9', 'CE93D8', 'FFCC80',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titreController.text = widget.note!.titre;
      _contenuController.text = widget.note!.contenu;
      _couleurChoisie = widget.note!.couleur.replaceAll('#', '');
    }
  }

  Color _hexToColor(String hex) {
    return Color(int.parse('FF$hex', radix: 16));
  }

  void _sauvegarder() {
    if (_titreController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le titre ne peut pas être vide')),
      );
      return;
    }

    if (widget.note != null) {
      widget.note!.titre = _titreController.text.trim();
      widget.note!.contenu = _contenuController.text.trim();
      widget.note!.couleur = '#$_couleurChoisie';
      widget.note!.dateModification = DateTime.now();
      Navigator.pop(context, widget.note);
    } else {
      final note = Note.nouveau(
        titre: _titreController.text.trim(),
        contenu: _contenuController.text.trim(),
        couleur: '#$_couleurChoisie',
      );
      Navigator.pop(context, note);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note != null ? 'Modifier' : 'Nouvelle Note'),
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _sauvegarder,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titreController,
              maxLength: 60,
              decoration: const InputDecoration(
                labelText: 'Titre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _contenuController,
              minLines: 4,
              maxLines: 10,
              decoration: const InputDecoration(
                labelText: 'Contenu',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Couleur :', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _couleurs.map((couleur) {
                return GestureDetector(
                  onTap: () => setState(() => _couleurChoisie = couleur),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _hexToColor(couleur),
                      shape: BoxShape.circle,
                      border: _couleurChoisie == couleur
                          ? Border.all(color: Colors.black, width: 3)
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}