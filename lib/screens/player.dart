import 'package:flutter/material.dart';
import 'package:flutter_state/models/playlist.dart';
import 'package:flutter_state/models/preferensi.dart';
import 'package:provider/provider.dart';

class FitPlayer extends StatelessWidget {
  const FitPlayer({super.key, required this.title});
  final String title;

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Pemutar Lagu FIT'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Consumer<LaguSaatIniModel>(
            builder: (context, lagu, child) => Image.asset(
              '${lagu.saatIni.imagePath}',
              height: 300,
              width: 400,
              alignment: Alignment.center,
            ),
          ),
          Consumer<LaguSaatIniModel>(
            builder: (context, lagu, child) => Padding(
              padding: const EdgeInsets.only(bottom: 16, top: 10),
              child: Text(
                '${lagu.saatIni.judul}',
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Consumer<PreferencesModel>(
            builder: (context, prefs, child) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    prefs.acak = !prefs.acak;
                    _showSnackbar(
                      context,
                      prefs.acak ? 'Main secara acak' : 'Main secara berurutan',
                    );
                  },
                  icon: Icon(
                    Icons.shuffle,
                    color: prefs.acak ? Colors.green : Colors.grey,
                  ),
                  label: Text(
                    'ACAK',
                    style: TextStyle(
                      color: prefs.acak ? Colors.green : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(
                      color: prefs.acak ? Colors.green : Colors.grey,
                      width: 2,
                    ),
                    backgroundColor: prefs.acak
                        ? Colors.green.withOpacity(0.1)
                        : Colors.transparent,
                    elevation: 0,
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    prefs.berulang = !prefs.berulang;
                    _showSnackbar(
                      context,
                      prefs.berulang ? 'Playlist berulang' : 'Playlist tidak berulang',
                    );
                  },
                  icon: Icon(
                    Icons.repeat,
                    color: prefs.berulang ? Colors.green : Colors.grey,
                  ),
                  label: Text(
                    'BERULANG',
                    style: TextStyle(
                      color: prefs.berulang ? Colors.green : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(
                      color: prefs.berulang ? Colors.green : Colors.grey,
                      width: 2,
                    ),
                    backgroundColor: prefs.berulang
                        ? Colors.green.withOpacity(0.1)
                        : Colors.transparent,
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: PlaylistModel.daftarLagu.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(left: 16, top: 8, right: 16),
                  child: ListTile(
                    title: Text(
                      "${PlaylistModel.daftarLagu[index].judul} (${PlaylistModel.daftarLagu[index].artis})",
                    ),
                    onTap: () {
                      var laguSaatIni = context.read<LaguSaatIniModel>();
                      laguSaatIni.saatIni = PlaylistModel.daftarLagu[index];
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
