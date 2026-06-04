import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../theme/brand_assets.dart';

/// The shareable "selo de membro" card — a native Flutter recreation of the
/// `Card de Membro - standalone.html` design (NOT a rendered HTML).
///
/// Fixed Story canvas (1080×1920, 9:16). Everything is laid out in the design's
/// own 1080-px coordinate space and scaled by [width] / 1080, so the same widget
/// works both as an on-screen preview and as the source for an off-screen PNG
/// capture (render at a small [width], grab it at a high `pixelRatio`).
///
/// The animal name and member number come in by parameter — never hard-coded.
class CardMembro extends StatelessWidget {
  const CardMembro({
    super.key,
    required this.animalName,
    required this.memberNumber,
    this.tint,
    this.width = 360,
  });

  /// The member's animal, shown as the dominant headline (e.g. "JARARACA").
  final String animalName;

  /// Sequential club number, shown as "MEMBRO Nº #247".
  final int memberNumber;

  /// Ink color for the medallion creature. Falls back to the brand red.
  /// Must be a brand palette color (see [BrandAssets]).
  final Color? tint;

  /// On-screen width of the rendered card. Height follows the 9:16 ratio.
  final double width;

  // ---- Reference palette, taken verbatim from the HTML :root ----
  static const Color _papel = Color(0xFFECE4CB); // fundo creme
  static const Color _medalha = Color(0xFFE2D8B9); // creme sombreado do medalhão
  static const Color _vermelho = Color(0xFFDD3F1E); // vermelho da marca
  static const Color _tinta = Color(0xFF2B2620); // escuro

  // Design canvas the HTML lays everything out against.
  static const double _canvasW = 1080;
  static const double _canvasH = 1920; // 9:16

  @override
  Widget build(BuildContext context) {
    final double k = width / _canvasW; // scale design-px → logical-px
    double s(double px) => px * k;

    final Color art = tint ?? AppColors.vermelhao;

    return SizedBox(
      width: width,
      height: width * (_canvasH / _canvasW),
      // A Material ancestor gives the Text widgets a clean DefaultTextStyle —
      // without it, off-screen capture renders the yellow "missing Material"
      // debug underline beneath each line of text.
      child: Material(
        type: MaterialType.transparency,
        child: ColoredBox(
          color: _papel,
          child: Padding(
            // padding:130px 96px 96px (top, sides, bottom)
            padding: EdgeInsets.fromLTRB(s(96), s(130), s(96), s(96)),
            child: Column(
              children: <Widget>[
                _seal(s),
                Expanded(child: Center(child: _medal(s, art))),
                _ident(s),
                SizedBox(height: s(64)),
                _Paw(size: s(62), color: _tinta),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 4 · club seal (top anchor): a red pill outline with a double ring.
  Widget _seal(double Function(double) s) {
    final TextStyle nameStyle = GoogleFonts.archivo(
      fontWeight: FontWeight.w800,
      fontSize: s(38),
      height: 1,
      letterSpacing: s(38) * 0.16,
      color: _vermelho,
    );
    return Container(
      padding: EdgeInsets.fromLTRB(s(56), s(26), s(56), s(30)),
      decoration: BoxDecoration(
        color: _papel,
        borderRadius: BorderRadius.circular(s(999)),
        border: Border.all(color: _vermelho, width: s(4)),
        boxShadow: <BoxShadow>[
          // box-shadow:0 0 0 6px papel, 0 0 0 8px vermelho (red ring shows 2px)
          BoxShadow(color: _vermelho, spreadRadius: s(8)),
          BoxShadow(color: _papel, spreadRadius: s(6)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text('★', style: nameStyle.copyWith(fontSize: s(26), letterSpacing: 0)),
              SizedBox(width: s(22)),
              Text('CLUBE DOS ANIMAIS', style: nameStyle),
              SizedBox(width: s(22)),
              Text('★', style: nameStyle.copyWith(fontSize: s(26), letterSpacing: 0)),
            ],
          ),
          SizedBox(height: s(14)),
          Text(
            'SÓ POR CONVITE',
            style: GoogleFonts.archivo(
              fontWeight: FontWeight.w700,
              fontSize: s(18),
              height: 1,
              letterSpacing: s(18) * 0.42,
              color: _vermelho.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  /// 1 · animal medallion (dominant): bordered squircle holding the creature.
  /// With only the .glb available, this uses the brand silhouette placeholder
  /// in the member's tint — same framing the 3D render would land in.
  Widget _medal(double Function(double) s, Color art) {
    return Container(
      width: s(760),
      height: s(760),
      padding: EdgeInsets.all(s(30)),
      decoration: BoxDecoration(
        color: _medalha,
        border: Border.all(color: _tinta, width: s(11)),
        borderRadius: BorderRadius.circular(s(84)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(s(56)),
        child: Padding(
          padding: EdgeInsets.all(s(40)),
          child: Image.asset(
            BrandAssets.bicho(art),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  /// 2 · name + 3 · number.
  Widget _ident(double Function(double) s) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // Big headline; never let a long name overflow the card width.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            animalName.toUpperCase(),
            maxLines: 1,
            style: GoogleFonts.archivo(
              fontWeight: FontWeight.w900,
              fontSize: s(236),
              height: 0.84,
              letterSpacing: s(236) * -0.035,
              color: _vermelho,
            ),
          ),
        ),
        SizedBox(height: s(26)),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.archivo(
                fontWeight: FontWeight.w800,
                fontSize: s(88),
                height: 1,
                letterSpacing: s(88) * -0.01,
                color: _tinta,
              ),
              children: <InlineSpan>[
                const TextSpan(text: 'MEMBRO Nº '),
                TextSpan(
                  text: '#${memberNumber.toString().padLeft(3, '0')}',
                  style: const TextStyle(color: _vermelho),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 4b · footer paw (identity anchor) — the same four-pad shape as the HTML SVG.
class _Paw extends StatelessWidget {
  const _Paw({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _PawPainter(color)),
    );
  }
}

class _PawPainter extends CustomPainter {
  const _PawPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    // viewBox 0 0 24 24, scaled to the painter size.
    final double u = size.width / 24.0;
    // main pad: ellipse cx12 cy16 rx7 ry6
    canvas.drawOval(
      Rect.fromCenter(center: Offset(12 * u, 16 * u), width: 14 * u, height: 12 * u),
      paint,
    );
    // toes: three circles r2.6
    canvas.drawCircle(Offset(5 * u, 8 * u), 2.6 * u, paint);
    canvas.drawCircle(Offset(11 * u, 6 * u), 2.6 * u, paint);
    canvas.drawCircle(Offset(17 * u, 8 * u), 2.6 * u, paint);
  }

  @override
  bool shouldRepaint(_PawPainter oldDelegate) => oldDelegate.color != color;
}
