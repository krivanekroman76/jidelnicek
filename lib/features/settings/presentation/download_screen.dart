import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Landing and download screen for family testing and PWA installation instructions.
class DownloadScreen extends StatelessWidget {
  const DownloadScreen({super.key});

  static const String _googleDriveUrl =
      'https://drive.google.com/drive/folders/1KXYF_s5UWbCcbb_0xOY6qMLgWCsaohXh?usp=sharing';

  static const String _githubReleaseUrl =
      'https://github.com/krivanekroman76/jidelnicek/releases/tag/Jidelnicek';

  Future<void> _openUrl(BuildContext context, String urlString) async {
    final uri = Uri.parse(urlString);
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Odkaz se nepodařilo otevřít.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stažení a instalace aplikací'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jídelníček - Rodinná testovací verze',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Chytrá aplikace pro plánování jídel, správu receptů, přehled skladu a sdílený nákupní seznam v rámci celé rodiny. '
                        'Tato verze je určena pro testování a společné používání s rodinou.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.desktop_windows, size: 28),
                      const SizedBox(width: 12),
                      Text('Windows Desktop', style: theme.textTheme.titleLarge),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Stáhněte si nejnovější verzi pro Windows počítače. Po stažení ZIP archiv rozbalte do libovolné složky a spusťte soubor jidelnicek.exe.',
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _openUrl(context, _googleDriveUrl),
                        icon: const Icon(Icons.download),
                        label: const Text('Stáhnout z Google Drive (.zip)'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _openUrl(context, _githubReleaseUrl),
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('GitHub Release'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.phone_iphone, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        'Mobilní zařízení (iOS & Android)',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Apple iOS (iPhone / iPad)', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text(
                    '1. Otevřete tuto webovou adresu v prohlížeči Safari.\n'
                        '2. Klepněte na tlačítko Sdílet (čtvereček se šipkou nahoru).\n'
                        '3. V nabídce vyberte „Přidat na plochu“.\n'
                        '4. Potvrďte klepnutím na „Přidat“. Aplikace se vám objeví na ploše jako samostatná webová appka.',
                  ),
                  const SizedBox(height: 16),
                  Text('Google Android', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text(
                    '1. Otevřete tuto webovou adresu v prohlížeči Google Chrome.\n'
                        '2. Klepněte na menu se třemi tečkami v pravém horním rohu.\n'
                        '3. Vyberte „Přidat na plochu“ nebo „Nainstalovat aplikaci“.\n'
                        '4. Potvrďte instalaci. Aplikace se chová jako klasická mobilní aplikace.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}