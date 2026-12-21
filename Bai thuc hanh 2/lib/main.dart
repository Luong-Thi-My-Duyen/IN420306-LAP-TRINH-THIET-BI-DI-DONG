import 'package:flutter/material.dart';

void main() => runApp(const Lab2App());

class Lab2App extends StatelessWidget {
  const Lab2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const Lab2HomePage(),
    );
  }
}

class Lab2HomePage extends StatefulWidget {
  const Lab2HomePage({super.key});

  @override
  State<Lab2HomePage> createState() => _Lab2HomePageState();
}

class _Lab2HomePageState extends State<Lab2HomePage> {
int _bottomIndex = 0;

@override
Widget build(BuildContext context) {
const studentName = 'Lương Thị Mỹ Duyên';
const studentEmail = '0024416565@dthu.edu.vn';

final pages = <Widget>[
const TravelTabPage(),
const UserFormPage(),
const Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Icon(Icons.camera_alt, size: 120, color: Colors.blue),
SizedBox(height: 12),
Text('Chụp ảnh', style: TextStyle(fontSize: 20)),
],
),
),
];

return Scaffold(
appBar: AppBar(title: const Text(studentName)),
drawer: Drawer(
child: ListView(
padding: EdgeInsets.zero,
children: [
const UserAccountsDrawerHeader(
accountName: Text(studentName),
accountEmail: Text(studentEmail),
currentAccountPicture: CircleAvatar(
child: Text('D', style: TextStyle(fontSize: 24)),
),
),
ListTile(
leading: const Icon(Icons.inbox),
title: const Text('Hộp thư'),
onTap: () => Navigator.pop(context),
),
ListTile(
leading: const Icon(Icons.home),
title: const Text('Chính'),
onTap: () {
setState(() => _bottomIndex = 0);
Navigator.pop(context);
},
),
ListTile(
leading: const Icon(Icons.group),
title: const Text('Mạng xã hội'),
onTap: () => Navigator.pop(context),
),
ListTile(
leading: const Icon(Icons.local_offer),
title: const Text('Khuyến mãi'),
onTap: () => Navigator.pop(context),
),
],
),
),
body: pages[_bottomIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _bottomIndex,
onTap: (index) => setState(() => _bottomIndex = index),
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
],
),
);
}
}

class TravelTabPage extends StatelessWidget {
  const TravelTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: const [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
              Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
              Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(child: Icon(Icons.directions_car, size: 160, color: Colors.blue)),
                Center(child: Icon(Icons.train, size: 160, color: Colors.green)),
                Center(child: Icon(Icons.directions_bike, size: 160, color: Colors.orange)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UserFormPage extends StatefulWidget {
  const UserFormPage({super.key});

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
final _formKey = GlobalKey<FormState>();
final _lastNameController = TextEditingController();
final _firstNameController = TextEditingController();
final _birthDateController = TextEditingController();

String _gender = 'Nam';
double _age = 20;

@override
void dispose() {
_lastNameController.dispose();
_firstNameController.dispose();
_birthDateController.dispose();
super.dispose();
}

String? _validateMinLength(String? value) {
if (value == null || value.trim().length <= 3) {
return 'Bắt buộc nhập trên 3 ký tự';
}
return null;
}

Future<void> _pickBirthDate() async {
final now = DateTime.now();
final picked = await showDatePicker(
context: context,
initialDate: DateTime(now.year - 20, now.month, now.day),
firstDate: DateTime(1926),
lastDate: now,
);
if (picked != null) {
_birthDateController.text =
'${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
}
}

void _submitForm() {
if (!_formKey.currentState!.validate()) return;

final fullName =
'${_lastNameController.text.trim()} ${_firstNameController.text.trim()}';
final birthDate = _birthDateController.text.trim();

showDialog<void>(
context: context,
builder: (dialogContext) => AlertDialog(
title: const Text('Chúc mừng'),
content: Text(
'Đã lưu thông tin người dùng:\n'
'• Họ và tên: $fullName\n'
'• Giới tính: $_gender\n'
'• Độ tuổi: ${_age.round()}\n'
'• Ngày sinh: $birthDate',
),
actions: [
TextButton(
onPressed: () {
Navigator.of(dialogContext).pop();_formKey.currentState!.reset();
_lastNameController.clear();
_firstNameController.clear();
_birthDateController.clear();
setState(() {
_gender = 'Nam';
_age = 20;
});
},
child: const Text('OK'),
),
],
),
);
}

@override
Widget build(BuildContext context) {
return SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Form(
key: _formKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Row(
children: [
Expanded(
child: TextFormField(
controller: _lastNameController,
decoration: const InputDecoration(
labelText: 'Họ',
border: OutlineInputBorder(),
),
validator: _validateMinLength,
),
),
const SizedBox(width: 12),
Expanded(
child: TextFormField(
controller: _firstNameController,
decoration: const InputDecoration(
labelText: 'Tên',
border: OutlineInputBorder(),
),
validator: _validateMinLength,
),
),
],
),
const SizedBox(height: 16),
const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.w600)),
Row(
children: [
Expanded(
child: RadioListTile<String>(
title: const Text('Nam'),
value: 'Nam',
groupValue: _gender,
contentPadding: EdgeInsets.zero,
onChanged: (value) => setState(() => _gender = value!),
),
),
Expanded(
child: RadioListTile<String>(
title: const Text('Nữ'),
value: 'Nữ',
groupValue: _gender,
contentPadding: EdgeInsets.zero,
onChanged: (value) => setState(() => _gender = value!),
),
),
],
),
const SizedBox(height: 8),
Text('Độ tuổi: ${_age.round()}',
style: const TextStyle(fontWeight: FontWeight.w600)),
Slider(
min: 0,
max: 100,
divisions: 100,
label: '${_age.round()}',
value: _age,
onChanged: (value) => setState(() => _age = value),
),
const SizedBox(height: 8),
TextFormField(
controller: _birthDateController,readOnly: true,
  decoration: InputDecoration(
    labelText: 'Ngày sinh',
    border: const OutlineInputBorder(),
    suffixIcon: IconButton(
      icon: const Icon(Icons.calendar_month),
      onPressed: _pickBirthDate,
    ),
  ),
  onTap: _pickBirthDate,
  validator: (value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng chọn ngày sinh';
    }
    return null;
  },
),
  const SizedBox(height: 20),
  ElevatedButton(
    onPressed: _submitForm,
    child: const Text('Gửi thông tin'),
  ),
],
),
),
);
}
}