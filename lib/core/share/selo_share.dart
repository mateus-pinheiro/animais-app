import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../theme/app_colors.dart';
import '../theme/brand_assets.dart';
import '../widgets/card_membro.dart';

/// Renders a [CardMembro] off-screen, captures it as a high-resolution PNG and
/// hands it to the native share sheet (Instagram, WhatsApp, …).
///
/// The card is mounted in the overlay far off-screen (so it never flashes),
/// painted into a [RepaintBoundary], then grabbed via
/// [RenderRepaintBoundary.toImage] at `pixelRatio: 3`. At a 360-px base width
/// that yields a crisp 1080×1920 Story image.
Future<void> shareSeloMembro(
  BuildContext context, {
  required String animalName,
  required int memberNumber,
  Color? tint,
}) async {
  final Color art = tint ?? AppColors.vermelhao;
  final OverlayState overlay = Overlay.of(context, rootOverlay: true);
  final GlobalKey boundaryKey = GlobalKey();
  const double baseWidth = 360; // 1080 / 3 → captured at pixelRatio 3 = 1080px

  // Make sure the fonts and the medallion art are ready before we paint, or the
  // capture comes out blank / with fallback glyphs.
  await GoogleFonts.pendingFonts(<TextStyle>[
    GoogleFonts.archivo(),
    GoogleFonts.hankenGrotesk(),
  ]);
  if (context.mounted) {
    await precacheImage(AssetImage(BrandAssets.bicho(art)), context);
  }

  final OverlayEntry entry = OverlayEntry(
    builder: (BuildContext _) => Positioned(
      left: -10000,
      top: -10000,
      child: RepaintBoundary(
        key: boundaryKey,
        child: CardMembro(
          animalName: animalName,
          memberNumber: memberNumber,
          tint: art,
          width: baseWidth,
        ),
      ),
    ),
  );
  overlay.insert(entry);

  try {
    // Let the off-screen subtree lay out and paint before capturing.
    await WidgetsBinding.instance.endOfFrame;
    await Future<void>.delayed(const Duration(milliseconds: 60));
    await WidgetsBinding.instance.endOfFrame;

    final RenderRepaintBoundary boundary =
        boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    final ByteData? data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (data == null) return;

    final Uint8List png = data.buffer.asUint8List();
    final Directory dir = await getTemporaryDirectory();
    final File file = File('${dir.path}/selo_membro_$memberNumber.png');
    await file.writeAsBytes(png);

    await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(file.path, mimeType: 'image/png')],
      ),
    );
  } finally {
    entry.remove();
  }
}
