import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../services/database_service.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
final _db = DatabaseService.instance;
final _uuid = const Uuid();
late Future<List<UserModel>> _usersFuture;

@override
void initState() {
super.initState();
_reload();
}

void _reload() {
setState(() {
_usersFuture = _db.getUsers();
});
}

void _openForm({UserModel? existing}) {
final nameCtrl = TextEditingController(text: existing?.name ?? '');
final emailCtrl = TextEditingController(text: existing?.email ?? '');
final ageCtrl = TextEditingController(
text: existing != null ? existing.age.toString() : '',
);

showModalBottomSheet(
context: context,
isScrollControlled: true,
builder: (ctx) => Padding(
padding: EdgeInsets.only(
left: 16,
right: 16,
top: 16,
bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
existing == null ? 'Thêm người dùng' : 'Sửa người dùng',
style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),
const SizedBox(height: 12),
TextField(
controller: nameCtrl,
decoration: const InputDecoration(labelText: 'Họ tên'),
),
TextField(
controller: emailCtrl,
decoration: const InputDecoration(labelText: 'Email'),
),
TextField(
controller: ageCtrl,
keyboardType: TextInputType.number,
decoration: const InputDecoration(labelText: 'Tuổi'),
),
const SizedBox(height: 16),
ElevatedButton(
onPressed: () async {
final name = nameCtrl.text.trim();
final email = emailCtrl.text.trim();
final age = int.tryParse(ageCtrl.text.trim()) ?? 0;
if (name.isEmpty || email.isEmpty) return;

final user = UserModel(
id: existing?.id ?? _uuid.v4(),
name: name,
email: email,
age: age,
);
if (existing == null) {
await _db.insertUser(user);
} else {
await _db.editUser(user);
}
if (ctx.mounted) Navigator.pop(ctx);
_reload();
},
child: const Text('Lưu'),
),
],
),
),
);
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Bài 5 - SQLite Users')),
    floatingActionButton: FloatingActionButton(
      onPressed: () => _openForm(),
      child: const Icon(Icons.add),
    ),
    body: FutureBuilder<List<UserModel>>(
      future: _usersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Lỗi: ${snapshot.error}'));
        }
        final users = snapshot.data ?? [];
        if (users.isEmpty) {
          return const Center(child: Text('Chưa có dữ liệu người dùng.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final u = users[index];
            return Card(
              child: ListTile(
                title: Text(u.name),
                subtitle: Text('${u.email} • Tuổi: ${u.age}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _openForm(existing: u),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        await _db.deleteUser(u.id);
                        _reload();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ),
  );
}
}
