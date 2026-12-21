import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProfilePage(),
  ),
);

class ProfilePage extends StatelessWidget {
const ProfilePage({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFEAF3FC),
appBar: AppBar(
backgroundColor: const Color(0xFF2196F3),
foregroundColor: Colors.white,
centerTitle: true,
title: const Text(
'Hồ sơ cá nhân',
style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
),
),
body: Center(
child: Container(
width: 320,
padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(24),
boxShadow: const [
BoxShadow(
color: Color(0x1F000000),
blurRadius: 20,
offset: Offset(0, 8),
),
],
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
ClipOval(
child: Image.network(
'https://api.dicebear.com/9.x/pixel-art/png?seed=Duyen',
width: 112,
height: 112,
fit: BoxFit.cover,
errorBuilder: (_, __, ___) => const CircleAvatar(
radius: 56,
backgroundColor: Color(0xFFF2F2F2),
child: Icon(Icons.person, size: 52, color: Color(0xFFD9536F)),
),
),
),
const SizedBox(height: 22),
const Text(
'Luong Thi My Duyen',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
color: Color(0xFF1F2937),
),
),
const SizedBox(height: 14),
const Text(
'MSSV: 0024416565',
style: TextStyle(fontSize: 15, color: Color(0xFF4B5563)),
),
const SizedBox(height: 8),
const Text(
'Ngành: Công nghệ thông tin',
style: TextStyle(fontSize: 15, color: Color(0xFF4B5563)),
),
const SizedBox(height: 8),
const Text(
'Khoa: Công nghệ và kỹ thuật',
textAlign: TextAlign.center,
style: TextStyle(fontSize: 15, color: Color(0xFF4B5563)),
),
const SizedBox(height: 4),
const Text(
'Trường Đại học Đồng Tháp',
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 16,fontWeight: FontWeight.w500,
  color: Color(0xFF1E88E5),
),
),
],
),
),
),
);
}
}
