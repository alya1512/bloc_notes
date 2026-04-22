import 'package:flutter/material.dart';
import '../models/note.dart';
import 'create_page.dart';

class DetailNotePage extends StatelessWidget {
  final Note note;
  const DetailNotePage({super.key, required this.note});

  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} à ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _hexToColor(note.couleur),
        title: Text(note.titre),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final modifiee = await Navigator.push<Note>(
                context,
                MaterialPageRoute(
                  builder: (_) => CreateNotePage(note: note),
                ),
              );
              if (modifiee != null) {
                Navigator.pop(context, modifiee);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Supprimer'),
                  content: const Text('Voulez-vous supprimer cette note ?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context, 'deleted');
                      },
                      child: const Text(
                        'Supprimer',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.titre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Créée le ${_formatDate(note.dateCreation)}',
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            if (note.dateModification != null)
              Text(
                'Modifiée le ${_formatDate(note.dateModification!)}',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            const Divider(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  note.contenu,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}