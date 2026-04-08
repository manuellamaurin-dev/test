import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'guide_screen.dart';
import 'events_screen.dart';
import 'travel_screen.dart';
import 'connect_screen.dart';
import 'profile_screen.dart';

/// Main navigation shell with bottom navigation bar
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // Tabs: 0=Guide, 1=Events/Travel, 2=+(create), 3=Connect, 4=Profile

  void _onTabTapped(int index) {
    if (index == 2) {
      // Center "+" button - show create bottom sheet
      _showCreateSheet();
      return;
    }
    setState(() => _currentIndex = index);
  }

  void _showCreateSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AuraColors.backgroundCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AuraColors.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text('Create New', style: AuraTextStyles.heading2),
            const SizedBox(height: 24),
            _CreateOption(
              icon: Icons.place_outlined,
              label: 'Suggest a Safe Space',
              onTap: () => Navigator.pop(context),
            ),
            _CreateOption(
              icon: Icons.event_outlined,
              label: 'Submit an Event',
              onTap: () => Navigator.pop(context),
            ),
            _CreateOption(
              icon: Icons.edit_outlined,
              label: 'Write a Post',
              onTap: () => Navigator.pop(context),
            ),
            _CreateOption(
              icon: Icons.group_add_outlined,
              label: 'Create a Group',
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex > 2 ? _currentIndex - 1 : _currentIndex,
        children: const [
          GuideScreen(),
          EventsScreen(),
          TravelScreen(),
          ConnectScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: AuraColors.bottomNavGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Home / Guide
                _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: '',
                  isSelected: _currentIndex == 0,
                  onTap: () => _onTabTapped(0),
                ),
                // People / Connect-like (Events + Travel)
                _NavItem(
                  icon: Icons.people_outline,
                  activeIcon: Icons.people,
                  label: '',
                  isSelected: _currentIndex == 1,
                  onTap: () => _onTabTapped(1),
                ),
                // Center "+" button
                GestureDetector(
                  onTap: () => _onTabTapped(2),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AuraColors.gold,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: AuraColors.textOnGold,
                      size: 28,
                    ),
                  ),
                ),
                // Notifications / Connect
                _NavItem(
                  icon: Icons.notifications_outlined,
                  activeIcon: Icons.notifications,
                  label: '',
                  isSelected: _currentIndex == 3,
                  onTap: () => _onTabTapped(3),
                ),
                // Profile
                _NavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: '',
                  isSelected: _currentIndex == 4,
                  onTap: () => _onTabTapped(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Icon(
          isSelected ? activeIcon : icon,
          color: isSelected ? AuraColors.gold : AuraColors.textMuted,
          size: 28,
        ),
      ),
    );
  }
}

class _CreateOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CreateOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AuraColors.gold.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AuraColors.gold),
      ),
      title: Text(label, style: AuraTextStyles.body),
      trailing: const Icon(
        Icons.chevron_right,
        color: AuraColors.textMuted,
      ),
      onTap: onTap,
    );
  }
}
