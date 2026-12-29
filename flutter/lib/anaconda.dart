// AnacondA_RemotE - personalizzazione basata su RustDesk (AGPL-3.0)
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String kAnacondaName = 'AnacondA_RemotE';
const String kAnacondaVersion = '1.0.2';
const String kSourceUrl = 'https://github.com/nakkero/AnacondA_RemotE';
const String kLicenseUrl =
    '$kSourceUrl/blob/versione-windows/LICENCE';

class AnacondaColors {
  AnacondaColors._();
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF2D680);
  static const Color goldDim = Color(0xFF8A7430);
  static const Color black = Color(0xFF000000);
  static const Color panel = Color(0xFF14120C);
  static const Color line = Color(0xFF3A3218);
}

/// L'app e' solo "telecomando": il telefono controlla il PC, mai il contrario.
const bool kOnlyControl = true;

/// Nessun account: niente accesso, rubrica o dispositivi del gruppo.
const bool kNoAccount = true;

/// Avviso legale richiesto dalla licenza AGPL-3.0: non rimuovere.
const String kLegalNotice =
    'Questo programma contiene software open source.\n\n'
    'Copyright © 2026 Purslane Tech Pte. Ltd. e collaboratori.\n'
    'Versione modificata, dicembre 2026.\n\n'
    'Distribuito con licenza GNU AGPL-3.0, senza alcuna garanzia. '
    'Puoi ridistribuirlo e modificarlo alle condizioni della licenza.';

void showLegalNotice(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Licenza open source'),
      content: const SingleChildScrollView(child: Text(kLegalNotice)),
      actions: [
        TextButton(
            onPressed: () => launchUrl(Uri.parse(kLicenseUrl),
                mode: LaunchMode.externalApplication),
            child: const Text('Licenza')),
        TextButton(
            onPressed: () => launchUrl(Uri.parse(kSourceUrl),
                mode: LaunchMode.externalApplication),
            child: const Text('Sorgenti')),
        TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK')),
      ],
    ),
  );
}
