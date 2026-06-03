import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Maps each animal-state id to its "stamp" color, used for the colored dot
/// and the border of the state chip. Falls back to [AppColors.tinta].
abstract final class StateColors {
  static const Map<String, Color> _byId = <String, Color>{
    'faminto': AppColors.vermelhao,
    'hibernando': AppColors.tinta,
    'no-cio': AppColors.rosaMaracuja,
    'predador': AppColors.tinta,
    'na-manada': AppColors.verdeMato,
    'na-tocaia': AppColors.azulPiscina,
    'desaparecido': AppColors.tinta,
    'domesticado': AppColors.verdeMato,
    'em-adestramento': AppColors.amareloPequi,
    'na-caca': AppColors.vermelhao,
    'alerta': AppColors.vermelhao,
    'online': AppColors.verdeMato,
    'offline': AppColors.tinta,
    'ligeiro': AppColors.amareloPequi,
    'cabreiro': AppColors.amareloPequi,
    'ligado': AppColors.azulPiscina,
    'mordido': AppColors.rosaMaracuja,
    'lascado': AppColors.rosaMaracuja,
    'correndo': AppColors.azulPiscina,
    'com-sangue-no-zoio': AppColors.vermelhao,
    'fudido': AppColors.tinta,
    'moscando': AppColors.amareloPequi,
  };

  static Color of(String stateId) => _byId[stateId] ?? AppColors.tinta;
}
