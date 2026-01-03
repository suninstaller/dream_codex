import 'package:flutter/material.dart';
import 'package:dream_codex/models/entry.dart';
import 'package:dream_codex/services/storage_service.dart';
import 'package:dream_codex/services/audio_service.dart';

class VaultScreen extends StatefulWidget {
  @override
  _VaultScreenState createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  List<Entry> entries = [];
  final AudioService audioService = AudioService();

  @override
  void initState() {
    super.initState();
    entries = StorageService.getAllEntries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dream Vault')),
      body: ListView.builder(
        itemCount: entries.length,
        itemBuilder: (ctx, i) {
          final e = entries[i];
          return ListTile(
            title: Text(e.date.toString().split(' ')[0]),
            subtitle: Text('${e.glyph} | 3AM: ${e.threeAmPath != null ? 'Yes' : 'No'} | Wake: ${e.wakePath != null ? 'Yes' : 'No'}'),
            leading: Image.asset('assets/images/${e.glyph}.png'),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(e.date.toString()),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (e.threeAmPath != null)
                        ElevatedButton(
                          onPressed: () => audioService.playRecording(e.threeAmPath!),
                          child: const Text('Play 3AM'),
                        ),
                      if (e.wakePath != null)
                        ElevatedButton(
                          onPressed: () => audioService.playRecording(e.wakePath!),
                          child: const Text('Play Wake'),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
