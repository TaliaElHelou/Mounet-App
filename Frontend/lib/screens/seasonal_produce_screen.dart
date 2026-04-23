import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class SeasonalProduceScreen extends StatefulWidget {
  const SeasonalProduceScreen({Key? key}) : super(key: key);

  @override
  State<SeasonalProduceScreen> createState() => _SeasonalProduceScreenState();
}

class _SeasonalProduceScreenState extends State<SeasonalProduceScreen> {
  final _searchController = TextEditingController();
  
  final List<ProduceItem> _produceItems = [
    ProduceItem(name: 'Tomatoes', season: 'Summer', startNotify: false, endNotify: false),
    ProduceItem(name: 'Oranges', season: 'Winter', startNotify: true, endNotify: false),
    ProduceItem(name: 'Strawberries', season: 'Spring', startNotify: false, endNotify: true),
    ProduceItem(name: 'Pumpkins', season: 'Fall', startNotify: false, endNotify: false),
    ProduceItem(name: 'Apples', season: 'Fall', startNotify: true, endNotify: true),
    ProduceItem(name: 'Cherries', season: 'Summer', startNotify: false, endNotify: false),
    ProduceItem(name: 'Grapes', season: 'Fall', startNotify: false, endNotify: false),
    ProduceItem(name: 'Watermelon', season: 'Summer', startNotify: false, endNotify: false),
  ];

  List<ProduceItem> get _filteredProduceItems {
    if (_searchController.text.isEmpty) {
      return _produceItems;
    }
    final query = _searchController.text.toLowerCase();
    return _produceItems.where((produce) {
      return produce.name.toLowerCase().contains(query) ||
          produce.season.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width,
                MediaQuery.of(context).size.height),
            painter: SubtleBackgroundPainter(),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      const Text(
                        'Seasonal Produce Notifications',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2D5F30),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Get notified when your favorite produce is in season',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildSearchBar(),
                      const SizedBox(height: 20),
                      ..._filteredProduceItems.asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        // Find the original index in _produceItems for state updates
                        final originalIndex = _produceItems.indexOf(item);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildProduceCard(item, originalIndex),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(selectedIndex: 1),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            color: Colors.black87,
          ),
          const Expanded(
            child: Text(
              'Seasonal Alerts',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2D5F30),
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            ),
            icon: const Icon(Icons.home_outlined, size: 24),
            color: Colors.black87,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {}); // Trigger rebuild on text change
        },
        decoration: InputDecoration(
          hintText: 'Search produce...',
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF5A9B5E)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildProduceCard(ProduceItem item, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/product-detail');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5A9B5E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.eco_outlined,
                      color: Color(0xFF5A9B5E),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Season: ${item.season}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildNotificationToggle(
                      label: 'Before season starts',
                      value: item.startNotify,
                      onChanged: (value) {
                        setState(() {
                          _produceItems[index].startNotify = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildNotificationToggle(
                      label: 'Before season ends',
                      value: item.endNotify,
                      onChanged: (value) {
                        setState(() {
                          _produceItems[index].endNotify = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationToggle({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: value ? const Color(0xFF5A9B5E).withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: value ? const Color(0xFF5A9B5E) : Colors.grey[300]!,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: value ? FontWeight.w600 : FontWeight.w400,
                color: value ? const Color(0xFF2D5F30) : Colors.black54,
              ),
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? const Color(0xFF5A9B5E) : Colors.white,
                border: Border.all(
                  color: value ? const Color(0xFF5A9B5E) : Colors.grey[400]!,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class ProduceItem {
  String name;
  String season;
  bool startNotify;
  bool endNotify;

  ProduceItem({
    required this.name,
    required this.season,
    required this.startNotify,
    required this.endNotify,
  });
}

class SubtleBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6DB970).withOpacity(0.03)
      ..style = PaintingStyle.fill;

    final path1 = Path();
    path1.moveTo(0, 0);
    path1.lineTo(size.width * 0.2, 0);
    path1.cubicTo(
      size.width * 0.15, size.height * 0.05,
      size.width * 0.1, size.height * 0.1,
      size.width * 0.05, size.height * 0.15,
    );
    path1.lineTo(0, size.height * 0.15);
    path1.close();
    canvas.drawPath(path1, paint);

    final path2 = Path();
    path2.moveTo(size.width * 0.8, size.height);
    path2.lineTo(size.width, size.height);
    path2.lineTo(size.width, size.height * 0.85);
    path2.cubicTo(
      size.width * 0.95, size.height * 0.9,
      size.width * 0.9, size.height * 0.95,
      size.width * 0.85, size.height,
    );
    path2.close();
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
