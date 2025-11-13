
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildHeader() {
  return Container(
    padding: const EdgeInsets.all(16),
    color: Colors.white,
    child: Column(
      children: [
        Row(
          children: [Text('agoda', style: GoogleFonts.quicksand(fontSize: 19))],
        ),
        Row(
          children: [
            _buildDot(Colors.red),
            _buildDot(Colors.orange),
            _buildDot(Colors.green),
            _buildDot(Colors.purple),
            _buildDot(Colors.blue),
          ],
        ),
      ],
    ),
  );
}

Widget _buildDot(Color color) {
  return Container(
    width: 8,
    height: 8,
    margin: const EdgeInsets.symmetric(horizontal: 2),
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

Widget buildCategoryCards() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(
          child: _buildCategoryCard(
            'ที่พัก\nทั้งหมด',
            Icons.home,
            Colors.pink[100]!,
            Colors.pink[600]!,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildCategoryCard(
            'เที่ยวบิน',
            Icons.flight,
            Colors.purple[100]!,
            Colors.purple[600]!,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildCategoryCard(
            'เที่ยวบิน\n+ที่พัก',
            Icons.flight_takeoff,
            Colors.blue[100]!,
            Colors.blue[600]!,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildCategoryCard(
            'กิจกรรม',
            Icons.local_activity,
            Colors.yellow[100]!,
            Colors.orange[600]!,
          ),
        ),
      ],
    ),
  );
}

Widget _buildCategoryCard(
  String title,
  IconData icon,
  Color bgColor,
  Color iconColor,
) {
  return Container(
    width: 100,
    height: 100,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: iconColor, size: 32),
        const SizedBox(height: 4),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

Widget buildQuickLinks() {
  return SizedBox(
    height: 50,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _buildQuickLinkChip('ที่พักส่วนตัว', Icons.home, true),
        _buildQuickLinkChip('ดีลสำหรับการเข้าพัก', Icons.calendar_month, false),
        _buildQuickLinkChip('ที่พักรายชั่วโมง', Icons.alarm, false),
        _buildQuickLinkChip('ข้อเสนอพิเศษ', Icons.card_giftcard, false),
        _buildQuickLinkChip('บริการเช่ารถ', Icons.directions_car, false),
      ],
    ),
  );
}

Widget _buildQuickLinkChip(String label, IconData icon, bool isSelected) {
  return Container(
    margin: const EdgeInsets.only(right: 12),
    child: Chip(
      backgroundColor: isSelected ? Colors.white : Colors.transparent,
      side: BorderSide.none,
      elevation: isSelected ? 2 : 0,
      label: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11)),
        ],
      ),
    ),
  );
}

Widget buildInfoBanner() {
  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.blue[50],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info, color: Colors.blue[600], size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: const Text(
                'สมาชิกจองได้ถูกกว่า! ล๊อกอินหรือสมัครสมาชิกเพื่อรับข้อเสนอพิเศษ และจองที่พักที่ร่วมรายการในราคาถูกลงได้เลย',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
        const SizedBox(height: 17),
        Row(
          children: [
            Spacer(),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'เข้าสู่ระบบ/สมัครสมาชิก',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildCategoryPromotions() {
  return Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ส่วนลดและโปรโมชั่นเที่ยวบิน/กิจกรรมท่องเที่ยว',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildCategoryPromoCard(
                'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400',
                '7%',
                'ส่วนลดจอง\nเที่ยวบินสูงสุด',
                Icons.flight,
              ),
            ),
            Expanded(
              child: _buildCategoryPromoCard(
                'https://images.unsplash.com/photo-1533929736458-ca588d08c8be?w=400',
                null,
                'กิจกรรมและทัวร์',
                Icons.local_activity,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildCategoryPromoCard(
  String imageUrl,
  String? discount,
  String title,
  IconData icon,
) {
  return Container(
    height: 140,
    margin: const EdgeInsets.only(right: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
    ),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.purple[900]!.withValues(alpha: 0.8),
          ],
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(color: Colors.white, fontSize: 15),
                textAlign: TextAlign.end,
              ),
              const SizedBox(width: 8),
              if (discount != null)
                Text(
                  discount,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ],
      ),
    ),
  );
}
