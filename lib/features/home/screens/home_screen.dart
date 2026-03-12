import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color brandGreen = Color(0xff55BB33);
  static const Color accentOrange = Color(0xffFF6B3D);
  static const Color pageBg = Color(0xffF5F5F5);
  static const Color cardBg = Color(0xffF0F0F0);

  int _currentNavIndex = 0;
  int _currentShortcutPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopArea(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    _buildDiscoverSection(
                      title: 'DISCOVER LIVE',
                      items: const [
                        _DiscoverItem(
                          image:
                              'https://picsum.photos/seed/mimpi_live_1/1200/800',
                          badge: 'LIVE',
                          viewers: '',
                          title: 'Gold Offer',
                          subtitle: 'Live Now',
                        ),
                        _DiscoverItem(
                          image:
                              'https://picsum.photos/seed/mimpi_live_2/1200/800',
                          badge: 'LIVE',
                          viewers: '',
                          title: 'Ramadan Deal',
                          subtitle: 'Flash Sale',
                        ),
                      ],
                    ),
                    _buildDiscoverSection(
                      title: 'DISCOVER VIDEO',
                      items: const [
                        _DiscoverItem(
                          image:
                              'https://picsum.photos/seed/mimpi_video_1/1200/800',
                          badge: '',
                          viewers: '27.1k',
                          title: 'Camera Picks',
                          subtitle: 'Best value now',
                        ),
                        _DiscoverItem(
                          image:
                              'https://picsum.photos/seed/mimpi_video_2/1200/800',
                          badge: '',
                          viewers: '19.7k',
                          title: 'Premium Cars',
                          subtitle: 'Drive in style',
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopArea() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: brandGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
            child: Row(
              children: [
                Expanded(child: _buildSearchBar()),
                const SizedBox(width: 14),
                _topActionIcon(
                  icon: Icons.shopping_cart_outlined,
                  badgeText: '99+',
                ),
                const SizedBox(width: 12),
                _topActionIcon(
                  icon: Icons.chat_bubble_outline,
                  badgeText: '85',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _statBlock(
                      icon: Icons.qr_code_scanner,
                      title: '৳0.00',
                      subtitle: '50% Off Voucher\nDaily',
                    ),
                  ),
                  _divider(),
                  Expanded(
                    child: _statBlock(
                      icon: Icons.monetization_on_outlined,
                      title: 'Check-in',
                      subtitle: 'Daily for free\ncoins!',
                    ),
                  ),
                  _divider(),
                  Expanded(
                    child: _statBlock(
                      icon: Icons.confirmation_num_outlined,
                      title: '50+',
                      subtitle: 'Vouchers /\nDiscounts',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: brandGreen,
                        width: 2,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'M',
                        style: TextStyle(
                          color: brandGreen,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Row(
                  children: const [
                    _ShortcutMenuItem(
                      icon: Icons.local_shipping_outlined,
                      label: 'Free Shipping\nIn 4 Hours',
                    ),
                    _ShortcutMenuItem(
                      icon: Icons.workspace_premium_outlined,
                      label: 'MimpiVIP',
                    ),
                    _ShortcutMenuItem(
                      icon: Icons.style_outlined,
                      label: '#GetReady\nWithMimpi',
                    ),
                    _ShortcutMenuItem(
                      icon: Icons.restaurant_outlined,
                      label: 'MimpiFood -\n99% OFF',
                    ),
                    _ShortcutMenuItem(
                      icon: Icons.storefront_outlined,
                      label: 'Official\nShops',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _pageDot(active: _currentShortcutPage == 0),
                    const SizedBox(width: 6),
                    _pageDot(active: _currentShortcutPage == 1),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        readOnly: true,
        showCursor: false,
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          hintText: 'CCD Camera',
          hintStyle: const TextStyle(
            color: Color(0xffB3B3B3),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          contentPadding: const EdgeInsets.only(top: 13),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 10),
            child: Icon(
              Icons.search,
              color: Color(0xffA8A8A8),
              size: 23,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 48,
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: const Color(0xffF3F3F3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: Color(0xff9F9F9F),
                size: 20,
              ),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 46,
            minHeight: 46,
          ),
        ),
      ),
    );
  }

  Widget _topActionIcon({
    required IconData icon,
    required String badgeText,
  }) {
    return SizedBox(
      width: 34,
      height: 34,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Icon(
              icon,
              color: Colors.white,
              size: 30,
            ),
          ),
          Positioned(
            top: -7,
            right: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(
                  color: accentOrange,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBlock({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: accentOrange,
          size: 22,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xff2B2B2B),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 12.5,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 54,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: Colors.grey.shade300,
    );
  }

  Widget _pageDot({required bool active}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: active ? 18 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white70,
        borderRadius: BorderRadius.circular(30),
      ),
    );
  }

  Widget _buildDiscoverSection({
    required String title,
    required List<_DiscoverItem> items,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: accentOrange,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade500,
                  size: 24,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  Expanded(child: _discoverCard(items[i])),
                  if (i != items.length - 1) const SizedBox(width: 10),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _discoverCard(_DiscoverItem item) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 176,
        color: Colors.grey.shade300,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                item.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 42,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: brandGreen,
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.08),
                      Colors.black.withOpacity(0.12),
                      Colors.black.withOpacity(0.48),
                    ],
                  ),
                ),
              ),
            ),
            if (item.badge.isNotEmpty)
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: accentOrange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.badge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            if (item.viewers.isNotEmpty)
              Positioned(
                left: 10,
                top: 10,
                child: Row(
                  children: [
                    Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        size: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.viewers,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentNavIndex,
      onTap: (index) {
        setState(() {
          _currentNavIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      selectedItemColor: accentOrange,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.store_mall_directory_outlined),
          label: 'Mall',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.live_tv_outlined),
          label: 'Live & Video',
        ),
        BottomNavigationBarItem(
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.notifications_none),
              Positioned(
                top: -6,
                right: -10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: accentOrange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '99+',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          label: 'Notifications',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Me',
        ),
      ],
    );
  }
}

class _ShortcutMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ShortcutMenuItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              icon,
              color: const Color(0xffFF6B3D),
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                height: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscoverItem {
  final String image;
  final String badge;
  final String viewers;
  final String title;
  final String subtitle;

  const _DiscoverItem({
    required this.image,
    required this.badge,
    required this.viewers,
    required this.title,
    required this.subtitle,
  });
}