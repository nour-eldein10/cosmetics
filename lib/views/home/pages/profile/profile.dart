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
    name: 'Jasmine Ahmed',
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
      backgroundColor: Color( 0xffD9D9D9),
      body: SafeArea(
        child: Stack(
          children: [
            // Gradient Background (Top portion only)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 280,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFE8D5FF), // Light purple
                      Color(0xFFFFB3D9), // Pink
                      Color(0xFFD4E5D4), // Light green
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
              

            // Main Content
            Stack(
              children: [
                Column(
                  children: [
                    
                    // Status Bar Space
                    const SizedBox(height: 222),
                
                    // Profile Header with Avatar (overlapping gradient)
                 
                
                    // Menu List
                    Expanded(
                      child: Container(
                        color: Color( 0xffD9D9D9),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 130, 20, 100),
                          child: MenuList(menuItems: _getMenuItems()),
                        ),
                      ),
                    ),
                  ],
                ),
                 Positioned(
                  left: 300,
                  
                  top: 150,
                   child: SizedBox(
                    height: 160,
                    child: Center(child: Positioned(
                      top: 22,
                      child: ProfileHeader(profile: _userProfile))),
                                   ),
                 ),
              ],
            ),

            // Bottom Navigation Bar
           
          ],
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
      mainAxisSize: MainAxisSize.min,
      children: [
        // Avatar with shadow
        Container(
          width: 100,
          height: 100,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:  Color( 0xffD9D9D9),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 15,
                offset: const Offset(0, 5),
                spreadRadius: 1,
              ),
            ],
          ),
          child: ClipOval(
            child: Image.network(
              profile.avatarUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.person, size: 50, color: Colors.grey),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Name
        Text(
          profile.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A5568),
            letterSpacing: -0.2,
            height: 1.2,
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
              padding: const EdgeInsets.only(bottom: 10),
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
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          decoration: BoxDecoration(
            color: Color( 0xffD9D9D9),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      menuItem.icon,
                      size: 22,
                      color: menuItem.isLogout
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF5A6A7A),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      menuItem.label,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: menuItem.isLogout
                            ? const Color(0xFFEF4444)
                            : const Color(0xFF3D4852),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
                if (!menuItem.isLogout)
                  Icon(
                    Icons.chevron_right,
                    size: 22,
                    color: const Color(0xFFADB5BD),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
