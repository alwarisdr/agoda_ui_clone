import 'package:flutter/material.dart';

class Buildsearchsection extends StatelessWidget {
  const Buildsearchsection({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ค้นหาที่พักเพิ่มเติมใน',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'บอกชื่อสถานที่ที่สนใจ',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(Icons.thumb_up, 'แนะนำ', true),
                _buildFilterChip(
                  Icons.volunteer_activism,
                  'คุ้มค่ากับเงินที่จ่าย',
                  false,
                ),
                _buildFilterChip(Icons.king_bed, 'ห้องขนาดใหญ่', false),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: 8,
            itemBuilder: (context, index) {
              return _buildHotelCard(
                'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=400',
                'ที่พักแนะนำ',
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _buildFilterChip(IconData icon, String title, bool isSelected) {
  return Container(
    margin: const EdgeInsets.only(right: 8),
    child: Chip(
      avatar: Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
      label: Text(title, style: const TextStyle(fontSize: 13)),
      backgroundColor: isSelected ? Colors.blue[100] : Colors.white,
      labelStyle: TextStyle(color: isSelected ? Colors.blue : Colors.grey[800]),
      side: isSelected
          ? BorderSide(color: Colors.blue)
          : const BorderSide(color: Colors.grey),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}

Widget _buildHotelCard(String imageUrl, String name) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withValues(alpha: 0.2),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.network(
            imageUrl,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              const Icon(Icons.location_on, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
