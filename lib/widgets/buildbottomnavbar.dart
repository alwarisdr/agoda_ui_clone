import 'package:flutter/material.dart';

class Buildbottomnavbar extends StatefulWidget {
  const Buildbottomnavbar({super.key});

  @override
  State<Buildbottomnavbar> createState() => _BuildbottomnavbarState();
}

class _BuildbottomnavbarState extends State<Buildbottomnavbar> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
         setState(() {
          _selectedIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue[600],
      unselectedItemColor: Colors.grey,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าหลัก'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'ที่พักถูกใจ'),
        BottomNavigationBarItem(icon: Icon(Icons.work), label: 'ทริปของฉัน'),
        BottomNavigationBarItem(icon: Icon(Icons.sell),label: 'ส่วนลด'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'อื่นๆ')
      ],
    );
  }
}
