import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = UserService();
    return Scaffold(
      appBar: AppBar(title: const Text('Quản lý người dùng (Admin)')),
      body: StreamBuilder<List<AppUser>>(
        stream: service.watchAllUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final users = snapshot.data ?? [];
          if (users.isEmpty) {
            return const Center(child: Text('Chưa có dữ liệu users'));
          }
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, i) {
              final u = users[i];
              return ListTile(
                title: Text(u.fullName.isEmpty ? u.email : u.fullName),
                subtitle: Text('${u.email} • role: ${u.role}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButton<String>(
                      value: u.role == 'admin' ? 'admin' : 'user',
                      items: const [
                        DropdownMenuItem(value: 'user', child: Text('user')),
                        DropdownMenuItem(value: 'admin', child: Text('admin')),
                      ],
                      onChanged: (val) {
                        if (val != null) service.updateRole(u.uid, val);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => service.deleteUserRecord(u.uid),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}