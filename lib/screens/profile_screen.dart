import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Container(
              width: double.infinity,
              height: 190,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE1C25E),
                    Color(0xFFB98945),
                  ],
                ),
              ),
              child: Stack(
                children: [

                  /// ICONS
                  const Positioned(
                    top: 12,
                    right: 16,
                    child: Row(
                      children: [
                        Icon(Icons.notifications_none, color: Colors.white),
                        SizedBox(width: 16),
                        Icon(Icons.settings, color: Colors.white),
                      ],
                    ),
                  ),

                  /// PROFILE CARD
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      height: 120,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF2F2F2),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(22),
                          topRight: Radius.circular(22),
                        ),
                      ),
                    ),
                  ),

                  /// AVATAR
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 4),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              "assets/images/seraj.png",
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// NAME
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "Seraj Al Mutawa",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2F2F2F),
                  ),
                ),
                SizedBox(width: 6),
                Icon(Icons.edit_outlined, size: 18, color: Color(0xFFD1A64B)),
              ],
            ),

            const SizedBox(height: 4),

            const Text(
              "Riyadh, Saudi Arabia",
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8D9BB0),
              ),
            ),

            const SizedBox(height: 16),

            /// MENU
            Container(
              color: Colors.white,
              child: Column(
                children: const [
                  ProfileItem(
                    icon: Icons.favorite_border,
                    title: "Favorite",
                    badge: "1",
                  ),
                  ProfileItem(
                    icon: Icons.language,
                    title: "Language",
                    trailing: "English",
                  ),
                  ProfileItem(
                    icon: Icons.headset_mic_outlined,
                    title: "Contact us",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// SIGN OUT
            Container(
              width: double.infinity,
              color: Colors.white,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, color: Color(0xFFD1A64B)),
                    SizedBox(width: 8),
                    Text(
                      "SIGN OUT",
                      style: TextStyle(
                        color: Color(0xFFD1A64B),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailing;
  final String? badge;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE4E7EC)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2F2F2F)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF2F2F2F),
              ),
            ),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFD1A64B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
          if (trailing != null)
            Text(
              trailing!,
              style: const TextStyle(
                color: Color(0xFF8D9BB0),
              ),
            ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right, color: Color(0xFF8D9BB0)),
        ],
      ),
    );
  }
}

class ProfileBottomBar extends StatelessWidget {
  const ProfileBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: const Color(0xFF2B2B2B),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomIcon(icon: Icons.home_outlined, label: "Home"),
          BottomIcon(icon: Icons.receipt_long, label: "Orders"),
          BottomIcon(icon: Icons.shopping_cart_outlined, label: "Cart"),
          BottomIcon(icon: Icons.person_outline, label: "Account", active: true),
        ],
      ),
    );
  }
}

class BottomIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const BottomIcon({
    super.key,
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFFE1C25E) : Colors.white;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}