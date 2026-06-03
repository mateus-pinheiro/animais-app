import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppL10n
/// returned by `AppL10n.of(context)`.
///
/// Applications need to include `AppL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppL10n.localizationsDelegates,
///   supportedLocales: AppL10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppL10n.supportedLocales
/// property.
abstract class AppL10n {
  AppL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppL10n? of(BuildContext context) {
    return Localizations.of<AppL10n>(context, AppL10n);
  }

  static const LocalizationsDelegate<AppL10n> delegate = _AppL10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('pt')];

  /// No description provided for @appName.
  ///
  /// In pt, this message translates to:
  /// **'Clube dos Animais'**
  String get appName;

  /// No description provided for @clubName.
  ///
  /// In pt, this message translates to:
  /// **'CLUBE DOS ANIMAIS'**
  String get clubName;

  /// No description provided for @wordmarkShort.
  ///
  /// In pt, this message translates to:
  /// **'OS ANIMAIS'**
  String get wordmarkShort;

  /// No description provided for @navBestiary.
  ///
  /// In pt, this message translates to:
  /// **'BESTIÁRIO'**
  String get navBestiary;

  /// No description provided for @navInvites.
  ///
  /// In pt, this message translates to:
  /// **'CONVITES'**
  String get navInvites;

  /// No description provided for @navYou.
  ///
  /// In pt, this message translates to:
  /// **'VOCÊ'**
  String get navYou;

  /// No description provided for @bestiaryTitle.
  ///
  /// In pt, this message translates to:
  /// **'O Bestiário'**
  String get bestiaryTitle;

  /// No description provided for @bestiarySubtitle.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 animal solto · você é um deles} other{{count} animais soltos · você é um deles}}'**
  String bestiarySubtitle(int count);

  /// No description provided for @invitesPill.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 CONVITE} other{{count} CONVITES}}'**
  String invitesPill(int count);

  /// No description provided for @statusCardTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tá como hoje?'**
  String get statusCardTitle;

  /// No description provided for @searchHint.
  ///
  /// In pt, this message translates to:
  /// **'Buscar animal…'**
  String get searchHint;

  /// No description provided for @filterAll.
  ///
  /// In pt, this message translates to:
  /// **'TODOS'**
  String get filterAll;

  /// No description provided for @memberPrefix.
  ///
  /// In pt, this message translates to:
  /// **'membro'**
  String get memberPrefix;

  /// No description provided for @statusSheetTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tá como?'**
  String get statusSheetTitle;

  /// No description provided for @statusSheetSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Seu estado animal aparece pra todo mundo no bestiário.'**
  String get statusSheetSubtitle;

  /// No description provided for @invitesTitle.
  ///
  /// In pt, this message translates to:
  /// **'Convites'**
  String get invitesTitle;

  /// No description provided for @invitesRemaining.
  ///
  /// In pt, this message translates to:
  /// **'CONVITES RESTANTES'**
  String get invitesRemaining;

  /// No description provided for @invitesRemainingOne.
  ///
  /// In pt, this message translates to:
  /// **'CONVITE RESTANTE'**
  String get invitesRemainingOne;

  /// No description provided for @invitesUnlimited.
  ///
  /// In pt, this message translates to:
  /// **'CONVITES ILIMITADOS'**
  String get invitesUnlimited;

  /// No description provided for @invitesBody.
  ///
  /// In pt, this message translates to:
  /// **'Escolha bem. Todo animal que você traz pro clube leva seu nome junto.'**
  String get invitesBody;

  /// No description provided for @invitesButton.
  ///
  /// In pt, this message translates to:
  /// **'CONVIDAR UM ANIMAL'**
  String get invitesButton;

  /// No description provided for @invitesFooter.
  ///
  /// In pt, this message translates to:
  /// **'Só por convite. Não tem fila, não tem lista de espera.'**
  String get invitesFooter;

  /// No description provided for @inviteSheetTitle.
  ///
  /// In pt, this message translates to:
  /// **'Manda o link'**
  String get inviteSheetTitle;

  /// No description provided for @inviteSheetBody.
  ///
  /// In pt, this message translates to:
  /// **'Esse animal entra com seu nome colado. Escolhe bem.'**
  String get inviteSheetBody;

  /// No description provided for @inviteSheetPreview.
  ///
  /// In pt, this message translates to:
  /// **'Pré-visualizar o convite'**
  String get inviteSheetPreview;

  /// No description provided for @youTitle.
  ///
  /// In pt, this message translates to:
  /// **'Você'**
  String get youTitle;

  /// No description provided for @openingTag.
  ///
  /// In pt, this message translates to:
  /// **'VOCÊ FOI CONVIDADO'**
  String get openingTag;

  /// No description provided for @openingHeadlineLine1.
  ///
  /// In pt, this message translates to:
  /// **'Você é\num animal.'**
  String get openingHeadlineLine1;

  /// No description provided for @openingHeadlineLine2.
  ///
  /// In pt, this message translates to:
  /// **'E isso aqui é um\nelogio.'**
  String get openingHeadlineLine2;

  /// No description provided for @openingBody.
  ///
  /// In pt, this message translates to:
  /// **'Um bando fechado onde só entra quem é animal de verdade, no talento e na vergonha alheia. Não é pra qualquer um. E alguém aqui dentro acabou de reconhecer o bicho em você.'**
  String get openingBody;

  /// No description provided for @openingRecognized.
  ///
  /// In pt, this message translates to:
  /// **'{inviter} te reconheceu como um dos nossos.'**
  String openingRecognized(String inviter);

  /// No description provided for @openingLooseCount.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{Já tem 1 animal solto aqui dentro.} other{Já tem {count} animais soltos aqui dentro.}}'**
  String openingLooseCount(int count);

  /// No description provided for @openingButton.
  ///
  /// In pt, this message translates to:
  /// **'QUERO VER MEU VEREDITO'**
  String get openingButton;

  /// No description provided for @openingFooter.
  ///
  /// In pt, this message translates to:
  /// **'SÓ POR CONVITE, SÓ PRA QUEM É ANIMAL DE VERDADE.'**
  String get openingFooter;

  /// No description provided for @verdictPulled.
  ///
  /// In pt, this message translates to:
  /// **'{inviter} te puxou pra dentro.'**
  String verdictPulled(String inviter);

  /// No description provided for @verdictTag.
  ///
  /// In pt, this message translates to:
  /// **'VEREDITO'**
  String get verdictTag;

  /// No description provided for @verdictHammer.
  ///
  /// In pt, this message translates to:
  /// **'E ele bateu o martelo:'**
  String get verdictHammer;

  /// No description provided for @verdictLooseCount.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{Já tem 1 animal solto aqui dentro.} other{Já tem {count} animais soltos aqui dentro.}}'**
  String verdictLooseCount(int count);

  /// No description provided for @verdictAccept.
  ///
  /// In pt, this message translates to:
  /// **'ACEITO O VEREDITO'**
  String get verdictAccept;

  /// No description provided for @verdictReject.
  ///
  /// In pt, this message translates to:
  /// **'Não sou {animal}… quero escolher meu bicho'**
  String verdictReject(String animal);

  /// No description provided for @verdictFooter.
  ///
  /// In pt, this message translates to:
  /// **'CONVITE ÚNICO. QUANDO VOCÊ ENTRAR, ELE QUEIMA.'**
  String get verdictFooter;

  /// No description provided for @selectorTitle.
  ///
  /// In pt, this message translates to:
  /// **'Discordou.\nEntão qual bicho você é?'**
  String get selectorTitle;

  /// No description provided for @selectorBody.
  ///
  /// In pt, this message translates to:
  /// **'Bicho de verdade ou codinome — no clube vale tudo. A aposta do convidador fica guardada (pra zoar depois).'**
  String get selectorBody;

  /// No description provided for @selectorInputHint.
  ///
  /// In pt, this message translates to:
  /// **'Inventa um codinome…'**
  String get selectorInputHint;

  /// No description provided for @selectorButton.
  ///
  /// In pt, this message translates to:
  /// **'ESCOLHE UM BICHO'**
  String get selectorButton;

  /// No description provided for @authTitle.
  ///
  /// In pt, this message translates to:
  /// **'Confirma que você é um animal'**
  String get authTitle;

  /// No description provided for @authSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Entrando como {animal}. Leva 1 toque — sem formulário, sem chatice.'**
  String authSubtitle(String animal);

  /// No description provided for @authPhoneHint.
  ///
  /// In pt, this message translates to:
  /// **'Seu telefone'**
  String get authPhoneHint;

  /// No description provided for @authPhoneButton.
  ///
  /// In pt, this message translates to:
  /// **'ENVIAR CÓDIGO'**
  String get authPhoneButton;

  /// No description provided for @authOtpHint.
  ///
  /// In pt, this message translates to:
  /// **'Código de verificação'**
  String get authOtpHint;

  /// No description provided for @authOtpButton.
  ///
  /// In pt, this message translates to:
  /// **'ENTRAR'**
  String get authOtpButton;

  /// No description provided for @authOtpSent.
  ///
  /// In pt, this message translates to:
  /// **'Mandamos um código pra {phone}.'**
  String authOtpSent(String phone);

  /// No description provided for @authFooter.
  ///
  /// In pt, this message translates to:
  /// **'O CONVITE SÓ QUEIMA QUANDO O CADASTRO COMPLETA.'**
  String get authFooter;

  /// No description provided for @welcomeTag.
  ///
  /// In pt, this message translates to:
  /// **'BEM-VINDO À MANADA'**
  String get welcomeTag;

  /// No description provided for @welcomeEnteredAs.
  ///
  /// In pt, this message translates to:
  /// **'VOCÊ ENTROU COMO'**
  String get welcomeEnteredAs;

  /// No description provided for @welcomeBody.
  ///
  /// In pt, this message translates to:
  /// **'Esse convite virou cinzas — era só seu. Agora você é oficialmente um animal do clube.'**
  String get welcomeBody;

  /// No description provided for @welcomeButton.
  ///
  /// In pt, this message translates to:
  /// **'ENTRAR NO BESTIÁRIO'**
  String get welcomeButton;

  /// No description provided for @nameDialogTitle.
  ///
  /// In pt, this message translates to:
  /// **'Como te chamam?'**
  String get nameDialogTitle;

  /// No description provided for @nameDialogBody.
  ///
  /// In pt, this message translates to:
  /// **'Seu nome de gente, pra galera saber quem é o bicho.'**
  String get nameDialogBody;

  /// No description provided for @nameDialogHint.
  ///
  /// In pt, this message translates to:
  /// **'Seu nome'**
  String get nameDialogHint;

  /// No description provided for @nameDialogButton.
  ///
  /// In pt, this message translates to:
  /// **'TÁ BOM, ENTRA AÍ'**
  String get nameDialogButton;

  /// No description provided for @edgeFooter.
  ///
  /// In pt, this message translates to:
  /// **'SÓ POR CONVITE · CLUBE DOS ANIMAIS'**
  String get edgeFooter;

  /// No description provided for @expiredTitle.
  ///
  /// In pt, this message translates to:
  /// **'Convite virou pó'**
  String get expiredTitle;

  /// No description provided for @expiredBody.
  ///
  /// In pt, this message translates to:
  /// **'Passou dos 7 dias e ninguém entrou. Pede um novo pra quem te chamou.'**
  String get expiredBody;

  /// No description provided for @usedTitle.
  ///
  /// In pt, this message translates to:
  /// **'Já foi devorado'**
  String get usedTitle;

  /// No description provided for @usedBody.
  ///
  /// In pt, this message translates to:
  /// **'Alguém já entrou por esse convite. Cada um vale uma entrada só.'**
  String get usedBody;

  /// No description provided for @memberTitle.
  ///
  /// In pt, this message translates to:
  /// **'Você já tá\nna manada'**
  String get memberTitle;

  /// No description provided for @memberBody.
  ///
  /// In pt, this message translates to:
  /// **'Esse link é pra novato. Você já é um animal daqui.'**
  String get memberBody;

  /// No description provided for @memberButton.
  ///
  /// In pt, this message translates to:
  /// **'IR PRO BESTIÁRIO'**
  String get memberButton;

  /// No description provided for @invalidTitle.
  ///
  /// In pt, this message translates to:
  /// **'Esse convite\nnão existe'**
  String get invalidTitle;

  /// No description provided for @invalidBody.
  ///
  /// In pt, this message translates to:
  /// **'Ele nunca existiu, ou veio quebrado. Confere com quem te mandou.'**
  String get invalidBody;

  /// No description provided for @back.
  ///
  /// In pt, this message translates to:
  /// **'VOLTAR'**
  String get back;

  /// No description provided for @noResults.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum animal solto com esse nome.'**
  String get noResults;
}

class _AppL10nDelegate extends LocalizationsDelegate<AppL10n> {
  const _AppL10nDelegate();

  @override
  Future<AppL10n> load(Locale locale) {
    return SynchronousFuture<AppL10n>(lookupAppL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppL10nDelegate old) => false;
}

AppL10n lookupAppL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'pt':
      return AppL10nPt();
  }

  throw FlutterError(
    'AppL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
