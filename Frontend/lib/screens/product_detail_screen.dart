import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _reminder1WeekBeforeStart = false;
  bool _reminder3DaysBeforeStart = false;
  bool _reminder1WeekBeforeEnd = false;
  bool _reminder3DaysBeforeEnd = false;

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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tomatoes',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w300,
                            color: Color(0xFF2D5F30),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.wb_sunny_outlined,
                                size: 20, color: Colors.grey[600]),
                            const SizedBox(width: 6),
                            Text(
                              'Summer',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        _buildSection('Description', [
                          'Fresh, locally grown tomatoes perfect for salads and cooking. Rich in vitamins and antioxidants.',
                        ]),
                        const SizedBox(height: 24),
                        _buildSection('Storage', [
                          'Store at room temperature for best flavor',
                          'Keep away from direct sunlight',
                          'Refrigerate only if fully ripe',
                        ]),
                        const SizedBox(height: 24),
                        _buildSection('Usage', [
                          'Perfect for fresh salads',
                          'Great for sauces and soups',
                          'Ideal for Mediterranean dishes',
                        ]),
                        const SizedBox(height: 30),
                        const Text(
                          'Set Reminders',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D5F30),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildReminderCheckbox(
                          '1 week before season starts',
                          _reminder1WeekBeforeStart,
                          (value) {
                            setState(() {
                              _reminder1WeekBeforeStart = value!;
                            });
                          },
                        ),
                        _buildReminderCheckbox(
                          '3 days before season starts',
                          _reminder3DaysBeforeStart,
                          (value) {
                            setState(() {
                              _reminder3DaysBeforeStart = value!;
                            });
                          },
                        ),
                        _buildReminderCheckbox(
                          '1 week before season ends',
                          _reminder1WeekBeforeEnd,
                          (value) {
                            setState(() {
                              _reminder1WeekBeforeEnd = value!;
                            });
                          },
                        ),
                        _buildReminderCheckbox(
                          '3 days before season ends',
                          _reminder3DaysBeforeEnd,
                          (value) {
                            setState(() {
                              _reminder3DaysBeforeEnd = value!;
                            });
                          },
                        ),
                      ],
                    ),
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
              'Product Details',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2D5F30),
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', (route) => false);
            },
            icon: const Icon(Icons.home_outlined, size: 24),
            color: Colors.black87,
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D5F30),
          ),
        ),
        const SizedBox(height: 12),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 8, right: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF5A9B5E),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildReminderCheckbox(
      String label, bool value, Function(bool?) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value ? const Color(0xFF5A9B5E) : Colors.grey[300]!,
          width: value ? 2 : 1,
        ),
      ),
      child: CheckboxListTile(
        title: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: Colors.black87,
            fontWeight: value ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFF5A9B5E),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
    );
  }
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
      size.width * 0.15,
      size.height * 0.05,
      size.width * 0.1,
      size.height * 0.1,
      size.width * 0.05,
      size.height * 0.15,
    );
    path1.lineTo(0, size.height * 0.15);
    path1.close();
    canvas.drawPath(path1, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}