import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/chat/presentation/chat_screen.dart';
import '../../features/offers/presentation/make_offer_screen.dart';
import '../../features/products/presentation/product_details_screen.dart';
import '../../features/products/presentation/product_form_screen.dart';
import '../../features/products/presentation/search_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/profile/presentation/profile_screens.dart';
import 'main_shell.dart';

class AppRoutes {
  const AppRoutes._();
  static const splash = '/splash';
  static const login = '/login';
  static const signup = '/signup';
  static const forgot = '/forgot-password';
  static const home = '/home';
  static const favorites = '/favorites';
  static const add = '/add';
  static const messages = '/messages';
  static const profile = '/profile';
  static const search = '/search';
  static const editProfile = '/edit-profile';

  static String product(String id) => '/product/$id';
  static String productEdit(String id) => '/product/$id/edit';
  static String productOffer(String id) => '/product/$id/offer';
  static String user(String id) => '/user/$id';
  static String chat(String id) => '/chat/$id';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '');
    final name = uri.path;

    MaterialPageRoute route(Widget page) =>
        MaterialPageRoute(builder: (_) => page, settings: settings);

    switch (name) {
      case splash:
        return route(const SplashScreen());
      case login:
        return route(const LoginScreen());
      case signup:
        return route(const SignupScreen());
      case forgot:
        return route(const ForgotPasswordScreen());
      case home:
        return route(const MainShell(initialTab: 0));
      case favorites:
        return route(const MainShell(initialTab: 1));
      case add:
        return route(const MainShell(initialTab: 2));
      case messages:
        return route(const MainShell(initialTab: 3));
      case profile:
        return route(const MainShell(initialTab: 4));
      case editProfile:
        return route(const EditProfileScreen());
      case search:
        final catStr = uri.queryParameters['category'];
        final categoryId = catStr != null ? int.tryParse(catStr) : null;
        return route(SearchScreen(categoryId: categoryId));
    }

    final parts = name.split('/').where((p) => p.isNotEmpty).toList();

    if (parts.length >= 2 && parts[0] == 'product') {
      final id = parts[1];
      if (parts.length == 3 && parts[2] == 'edit') {
        return route(ProductEditScreen(productId: id));
      }
      if (parts.length == 3 && parts[2] == 'offer') {
        return route(MakeOfferScreen(productId: id));
      }
      return route(ProductDetailsScreen(productId: id));
    }

    if (parts.length == 2 && parts[0] == 'user') {
      return route(PublicProfileScreen(userId: parts[1]));
    }

    if (parts.length == 2 && parts[0] == 'chat') {
      return route(ChatScreen(conversationId: parts[1]));
    }

    return route(const SplashScreen());
  }
}

extension AppNavigator on BuildContext {
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);

  Future<T?> pushReplacementNamed<T, TO>(String routeName,
          {Object? arguments, TO? result}) =>
      Navigator.of(this).pushReplacementNamed<T, TO>(routeName,
          arguments: arguments, result: result);

  void go(String routeName, {Object? arguments}) {
    Navigator.of(this).pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  Future<T?> push<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  void pop<T>([T? result]) {
    if (Navigator.of(this).canPop()) {
      Navigator.of(this).pop(result);
    }
  }

  bool canPop() => Navigator.of(this).canPop();
}
