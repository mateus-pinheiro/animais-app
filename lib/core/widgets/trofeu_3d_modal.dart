import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'trofeu_animal_3d.dart';

/// Opens the spinning [TrofeuAnimal3D] full-screen over the cream paper, with a
/// single close button. Used by the "Ver meu 3D" action on the profile screen.
Future<void> showTrofeu3D(BuildContext context, {Color? color}) {
  return showDialog<void>(
    context: context,
    barrierColor: AppColors.paper,
    builder: (BuildContext context) => _Trofeu3DView(color: color),
  );
}

class _Trofeu3DView extends StatelessWidget {
  const _Trofeu3DView({this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: AppColors.paper,
      child: SafeArea(
        child: Stack(
          children: <Widget>[
            Center(child: TrofeuAnimal3D(size: 340, color: color)),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: AppColors.tinta, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
