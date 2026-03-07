import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:auth0_flutter/auth0_flutter_web.dart';
import 'package:flutter/foundation.dart';
import 'auth_config.dart';

class AuthService extends ChangeNotifier {
  final Auth0 auth0 = Auth0(Auth0Config.domain, Auth0Config.clientId);
  late final Auth0Web auth0Web;
  Credentials? credentials;
  UserProfile? user;

  AuthService() {
    if (kIsWeb) {
      auth0Web = Auth0Web(Auth0Config.domain, Auth0Config.clientId);
    }
  }

  bool get isAuthenticated => credentials != null;

  Future<void> login() async {
    try {
      if (kIsWeb) {
        await auth0Web.loginWithRedirect(redirectUrl: 'http://localhost:59557');
        // Web flow completes via redirect, not locally here immediately
      } else {
        credentials = await auth0
            .webAuthentication(scheme: 'com.acehack')
            .login();
        user = credentials?.user;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Login failed: $e');
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      if (kIsWeb) {
        await auth0Web.logout(returnToUrl: 'http://localhost:59557');
      } else {
        await auth0.webAuthentication(scheme: 'com.acehack').logout();
      }
      credentials = null;
      user = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Logout failed: $e');
      rethrow;
    }
  }
}
