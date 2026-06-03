// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppL10nPt extends AppL10n {
  AppL10nPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Clube dos Animais';

  @override
  String get clubName => 'CLUBE DOS ANIMAIS';

  @override
  String get wordmarkShort => 'OS ANIMAIS';

  @override
  String get navBestiary => 'BESTIÁRIO';

  @override
  String get navInvites => 'CONVITES';

  @override
  String get navYou => 'VOCÊ';

  @override
  String get bestiaryTitle => 'O Bestiário';

  @override
  String bestiarySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animais soltos · você é um deles',
      one: '1 animal solto · você é um deles',
    );
    return '$_temp0';
  }

  @override
  String invitesPill(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count CONVITES',
      one: '1 CONVITE',
    );
    return '$_temp0';
  }

  @override
  String get statusCardTitle => 'Tá como hoje?';

  @override
  String get searchHint => 'Buscar animal…';

  @override
  String get filterAll => 'TODOS';

  @override
  String get memberPrefix => 'membro';

  @override
  String get statusSheetTitle => 'Tá como?';

  @override
  String get statusSheetSubtitle =>
      'Seu estado animal aparece pra todo mundo no bestiário.';

  @override
  String get invitesTitle => 'Convites';

  @override
  String get invitesRemaining => 'CONVITES RESTANTES';

  @override
  String get invitesRemainingOne => 'CONVITE RESTANTE';

  @override
  String get invitesUnlimited => 'CONVITES ILIMITADOS';

  @override
  String get invitesBody =>
      'Escolha bem. Todo animal que você traz pro clube leva seu nome junto.';

  @override
  String get invitesButton => 'CONVIDAR UM ANIMAL';

  @override
  String get invitesFooter =>
      'Só por convite. Não tem fila, não tem lista de espera.';

  @override
  String get inviteSheetTitle => 'Manda o link';

  @override
  String get inviteSheetBody =>
      'Esse animal entra com seu nome colado. Escolhe bem.';

  @override
  String get inviteSheetPreview => 'Pré-visualizar o convite';

  @override
  String get youTitle => 'Você';

  @override
  String get openingTag => 'VOCÊ FOI CONVIDADO';

  @override
  String get openingHeadlineLine1 => 'Você é\num animal.';

  @override
  String get openingHeadlineLine2 => 'E isso aqui é um\nelogio.';

  @override
  String get openingBody =>
      'Um bando fechado onde só entra quem é animal de verdade, no talento e na vergonha alheia. Não é pra qualquer um. E alguém aqui dentro acabou de reconhecer o bicho em você.';

  @override
  String openingRecognized(String inviter) {
    return '$inviter te reconheceu como um dos nossos.';
  }

  @override
  String openingLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Já tem $count animais soltos aqui dentro.',
      one: 'Já tem 1 animal solto aqui dentro.',
    );
    return '$_temp0';
  }

  @override
  String get openingButton => 'QUERO VER MEU VEREDITO';

  @override
  String get openingFooter =>
      'SÓ POR CONVITE, SÓ PRA QUEM É ANIMAL DE VERDADE.';

  @override
  String verdictPulled(String inviter) {
    return '$inviter te puxou pra dentro.';
  }

  @override
  String get verdictTag => 'VEREDITO';

  @override
  String get verdictHammer => 'E ele bateu o martelo:';

  @override
  String verdictLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Já tem $count animais soltos aqui dentro.',
      one: 'Já tem 1 animal solto aqui dentro.',
    );
    return '$_temp0';
  }

  @override
  String get verdictAccept => 'ACEITO O VEREDITO';

  @override
  String verdictReject(String animal) {
    return 'Não sou $animal… quero escolher meu bicho';
  }

  @override
  String get verdictFooter => 'CONVITE ÚNICO. QUANDO VOCÊ ENTRAR, ELE QUEIMA.';

  @override
  String get selectorTitle => 'Discordou.\nEntão qual bicho você é?';

  @override
  String get selectorBody =>
      'Bicho de verdade ou codinome — no clube vale tudo. A aposta do convidador fica guardada (pra zoar depois).';

  @override
  String get selectorInputHint => 'Inventa um codinome…';

  @override
  String get selectorButton => 'ESCOLHE UM BICHO';

  @override
  String get authTitle => 'Confirma que você é um animal';

  @override
  String authSubtitle(String animal) {
    return 'Entrando como $animal. Leva 1 toque — sem formulário, sem chatice.';
  }

  @override
  String get authPhoneHint => 'Seu telefone';

  @override
  String get authPhoneButton => 'ENVIAR CÓDIGO';

  @override
  String get authOtpHint => 'Código de verificação';

  @override
  String get authOtpButton => 'ENTRAR';

  @override
  String authOtpSent(String phone) {
    return 'Mandamos um código pra $phone.';
  }

  @override
  String get authFooter => 'O CONVITE SÓ QUEIMA QUANDO O CADASTRO COMPLETA.';

  @override
  String get welcomeTag => 'BEM-VINDO À MANADA';

  @override
  String get welcomeEnteredAs => 'VOCÊ ENTROU COMO';

  @override
  String get welcomeBody =>
      'Esse convite virou cinzas — era só seu. Agora você é oficialmente um animal do clube.';

  @override
  String get welcomeButton => 'ENTRAR NO BESTIÁRIO';

  @override
  String get nameDialogTitle => 'Como te chamam?';

  @override
  String get nameDialogBody =>
      'Seu nome de gente, pra galera saber quem é o bicho.';

  @override
  String get nameDialogHint => 'Seu nome';

  @override
  String get nameDialogButton => 'TÁ BOM, ENTRA AÍ';

  @override
  String get edgeFooter => 'SÓ POR CONVITE · CLUBE DOS ANIMAIS';

  @override
  String get expiredTitle => 'Convite virou pó';

  @override
  String get expiredBody =>
      'Passou dos 7 dias e ninguém entrou. Pede um novo pra quem te chamou.';

  @override
  String get usedTitle => 'Já foi devorado';

  @override
  String get usedBody =>
      'Alguém já entrou por esse convite. Cada um vale uma entrada só.';

  @override
  String get memberTitle => 'Você já tá\nna manada';

  @override
  String get memberBody => 'Esse link é pra novato. Você já é um animal daqui.';

  @override
  String get memberButton => 'IR PRO BESTIÁRIO';

  @override
  String get invalidTitle => 'Esse convite\nnão existe';

  @override
  String get invalidBody =>
      'Ele nunca existiu, ou veio quebrado. Confere com quem te mandou.';

  @override
  String get back => 'VOLTAR';

  @override
  String get noResults => 'Nenhum animal solto com esse nome.';
}
