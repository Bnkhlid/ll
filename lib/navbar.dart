import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _items = [
    {'label': 'Quran', 'asset': 'assets/images/icon/Vector.png'},
    {'label': 'Hadeth', 'asset': 'assets/images/icon/book-album.png'},
    {'label': 'Sebha', 'asset': 'assets/images/icon/ic_sebha.png'},
    {'label': 'Radio', 'asset': 'assets/images/icon/Vector2.png'},
    {'label': 'Time', 'asset': 'assets/images/icon/ic_time.png'},
  ];

  @override
  Widget build(BuildContext context) {
    final barBg = const Color(0xFFDAB879); // light beige
    final selectedBg = const Color(0xFF6B4F2B); // dark brown

    return Scaffold(
      bottomNavigationBar: Container(
        color: barBg,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: SafeArea(
          top: false,
          child: Row(
            children: List.generate(
              _items.length,
              (index) => _buildItem(index, selectedBg),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(int index, Color selectedBg) {
    final bool selected = _selectedIndex == index;
    final item = _items[index];

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selected ? selectedBg : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SizedBox(
                width: 40,
                height: 40,
                child: Image.asset(
                  item['asset']!,
                  color: selected ? Colors.white : Colors.black87,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 6),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: selected ? 1.0 : 0.0,
              child: Text(
                selected ? item['label']! : '',
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
