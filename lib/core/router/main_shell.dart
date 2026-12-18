import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bartering_app/features/widgets/app_bottom_nav.dart';

import '../../features/chat/data/unread_badge_provider.dart';
import '../../features/chat/presentation/messages_screen.dart';
import '../../features/favorites/presentation/favorites_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/products/presentation/product_form_screen.dart';
import '../../features/profile/presentation/profile_screens.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key, this.initialTab = 0});
  final int initialTab;

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab;
  }

  @override
  void didUpdateWidget(MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTab != oldWidget.initialTab) {
      setState(() => _currentIndex = widget.initialTab);
    }
  }

  static const List<Widget> _pages = [
    HomeScreen(),
    FavoritesScreen(),
    ProductFormScreen(),
    MessagesScreen(),
    MyProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: AppBottomNav(
        index: _currentIndex,
        messagesBadge: ref.watch(messagesBadgeProvider),
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
