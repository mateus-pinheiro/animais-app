/// Centralized route paths/names for GoRouter (deep-link ready).
abstract final class Routes {
  static const String bestiary = '/bestiary';
  static const String invites = '/invites';
  static const String you = '/you';

  /// Dev launcher for the invite flow + edge states (mock only).
  static const String flows = '/flows';

  // Invite flow (token-scoped, so deep links like /invite/<token> work later).
  static const String invite = '/invite/:token';
  static String inviteFor(String token) => '/invite/$token';
  static String verdictFor(String token) => '/invite/$token/verdict';
  static String selectorFor(String token) => '/invite/$token/selector';
  static String authFor(String token) => '/invite/$token/auth';
  static String welcomeFor(String token) => '/invite/$token/welcome';
}
