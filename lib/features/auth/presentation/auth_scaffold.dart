// Shared authentication screen scaffold.
import 'package:flutter/material.dart';
import 'package:mubadel/features/widgets/page_header.dart';

import '../../../core/theme/app_colors.dart';

/// Shared layout for Login / Signup / Forgot: header, centered logo, form,
/// and a bottom area pinned to the end of the screen.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    required this.bottom,
    this.logoSize = 190,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final Widget form;
  final Widget bottom;
  final double logoSize;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 26, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PageHeader(
                      title: title,
                      subtitle: subtitle,
                      showLogo: false,
                      onBack: onBack),
                  const SizedBox(height: 16),
                  Center(
                    child: Image.asset('assets/images/bartering_app_logo.png',
                        width: logoSize,
                        height: logoSize,
                        color: AppColors.canvas,
                        colorBlendMode: BlendMode.multiply,
                        fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 20),
                  form,
                  const SizedBox(height: 40),
                  bottom,
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      );
}

/// "Have an account? / [Log in]" block under the main button.
class AuthSwitchLink extends StatelessWidget {
  const AuthSwitchLink({super.key, required this.text, required this.action, required this.onTap});

  final String text;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted)),
          const SizedBox(height: 10),
          Material(
            color: AppColors.softMint,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 10),
                child: Text(action,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.forestGreen)),
              ),
            ),
          ),
        ],
      );
}
