import 'package:cosmetics/views/home/pages/profile/model.dart';
import 'package:flutter/material.dart';

// ============================================================================
// MAIN PROFILE PAGE
// ============================================================================

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final UserProfile _userProfile = const UserProfile(
    name: 'jasmine ahmed',
    avatarUrl:
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=400',
  );

  int _selectedBottomNavIndex = 3;

  void _onEditInfoTap() => debugPrint('Navigate to Edit Info');
  void _onOrderHistoryTap() => debugPrint('Navigate to Order History');
  void _onWalletTap() => debugPrint('Navigate to Wallet');
  void _onSettingsTap() => debugPrint('Navigate to Settings');
  void _onVoucherTap() => debugPrint('Navigate to Voucher');

  void _onLogoutTap() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              debugPrint('User logged out');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onBottomNavTap(int index) {
    setState(() => _selectedBottomNavIndex = index);
    debugPrint('Bottom nav item $index tapped');
  }

  List<ProfileMenuItem> _getMenuItems() {
    return [
      ProfileMenuItem(
        icon: Icons.edit_outlined,
        label: 'Edit Info',
        onTap: _onEditInfoTap,
      ),
      ProfileMenuItem(
        icon: Icons.history,
        label: 'Order History',
        onTap: _onOrderHistoryTap,
      ),
      ProfileMenuItem(
        icon: Icons.account_balance_wallet_outlined,
        label: 'Wallet',
        onTap: _onWalletTap,
      ),
      ProfileMenuItem(
        icon: Icons.settings_outlined,
        label: 'Settings',
        onTap: _onSettingsTap,
      ),
      ProfileMenuItem(
        icon: Icons.confirmation_number_outlined,
        label: 'Voucher',
        onTap: _onVoucherTap,
      ),
      ProfileMenuItem(
        icon: Icons.logout,
        label: 'Logout',
        onTap: _onLogoutTap,
        isLogout: true,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 100,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFFE8D5FF),
                                Color(0xFFFFB3D9),
                                Color(0xFFD4E5D4),
                              ],
                              stops: [0.0, 0.45, 0.95],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      height: 200,
                      right: 22,
                      left: 22,
                      top: 50,

                      child: ProfileHeader(profile: _userProfile),
                    ),
                    Positioned(
                      height: 500,
                      right: 22,
                      left: 22,
                      top: 300,
                      child: MenuList(menuItems: _getMenuItems()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// WIDGET COMPONENTS
// ============================================================================

class ProfileHeader extends StatelessWidget {
  final UserProfile profile;
  const ProfileHeader({Key? key, required this.profile}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.network(
              profile.avatarUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.person, size: 50),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profile.name,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A5568),
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

class MenuList extends StatelessWidget {
  final List<ProfileMenuItem> menuItems;
  const MenuList({Key? key, required this.menuItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: menuItems
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: MenuItem(menuItem: item),
            ),
          )
          .toList(),
    );
  }
}

class MenuItem extends StatelessWidget {
  final ProfileMenuItem menuItem;
  const MenuItem({Key? key, required this.menuItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: menuItem.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    menuItem.icon,
                    size: 24,
                    color: menuItem.isLogout
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF4A5568),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    menuItem.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: menuItem.isLogout
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF4A5568),
                    ),
                  ),
                ],
              ),
              if (!menuItem.isLogout)
                const Icon(
                  Icons.chevron_right,
                  size: 24,
                  color: Color(0xFF718096),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
