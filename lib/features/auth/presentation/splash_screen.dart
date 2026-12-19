// Splash screen.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../data/auth_repository.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  final bool _checking = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _boot());
  }

  Future<void> _boot() async {
    try {
      if (!Supabase.instance.isInitialized) {
        if (mounted) context.go(AppRoutes.login);
        return;
      }
      final repo = ref.read(authRepositoryProvider);
      await repo.enforceRememberMe().timeout(const Duration(seconds: 3));
      if (!mounted) return;
      if (repo.session != null) {
        context.go(AppRoutes.home);
      } else {
        context.go(AppRoutes.login);
      }
    } catch (_) {
      if (mounted) context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Stack(
        children: [
          // Logo area
          Positioned.fill(
            bottom: size.height * 0.42,
            child: Center(
              child: Image.asset('assets/images/bartering_app_logo.png',
                  width: size.width * 0.72,
                  color: AppColors.canvas,
                  colorBlendMode: BlendMode.multiply,
                  fit: BoxFit.contain),
            ),
          ),
          // Green curved bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: size.height * 0.5,
            child: ClipPath(
              clipper: _ArcClipper(),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.topStart,
                    end: AlignmentDirectional.bottomEnd,
                    colors: [
                      AppColors.forestGreen,
                      AppColors.forestGreen,
                      AppColors.splashGreenEnd,
                    ],
                    stops: [0, 0.45, 1],
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Text(
                        l.appName,
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                          color: AppColors.citrus,
                          height: 1.2,
                        ),
                      ),
                      Text(
                        l.tagline,
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w300,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          l.slogan,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: size.width * 0.45,
                        height: 52,
                        child: Material(
                          color: const Color(0xFFE6E8E7),
                          elevation: 3,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: _checking
                                ? null
                                : () => context.go(AppRoutes.login),
                            child: Center(
                              child: Text(l.start,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.deepPine)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArcClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const arc = 44.0;
    return Path()
      ..moveTo(0, arc)
      ..quadraticBezierTo(size.width / 2, -arc, size.width, arc)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}


