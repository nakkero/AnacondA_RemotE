// AnacondA_RemotE - personalizzazione basata su RustDesk (AGPL-3.0)
import 'package:flutter/material.dart';

const String kAnacondaName = 'AnacondA_RemotE';
const String kAnacondaVersion = '1.0.1';
const String kUpstreamVersion = '1.4.9';
const String kUpstreamUrl = 'https://github.com/rustdesk/rustdesk';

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
