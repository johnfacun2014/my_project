// import 'package:flutter/material.dart';
// import '../models/user.dart';
// import '../services/api_service.dart';
// // import 'user_form_screen.dart';
//
// class UserListScreen extends StatefulWidget {
//   const UserListScreen({super.key});
//
//   @override
//   State<UserListScreen> createState() => _UserListScreenState();
// }
//
// class _UserListScreenState extends State<UserListScreen> {
//   late Future<List<User>> _userList;
//
//   @override
//   void initState() {
//     super.initState();
//     _refreshUsers();
//   }
//
//   void _refreshUsers() {
//     setState(() {
//       _userList = ApiService.getUsers();
//     });
//   }
//
//   void _deleteUser(int id) async {
//     await ApiService.deleteUser(id);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("User deleted")),
//     );
//     _refreshUsers();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('User List')),
//       body: FutureBuilder<List<User>>(
//         future: _userList,
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           final users = snapshot.data!;
//           return ListView.builder(
//             itemCount: users.length,
//             itemBuilder: (context, index) {
//               final user = users[index];
//               return ListTile(
//                 title: Text(user.name),
//                 subtitle: Text(user.email),
//                 trailing: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.edit, color: Colors.blue),
//                       onPressed: () async {
//                         // await Navigator.push(
//                         //   context,
//                         //   MaterialPageRoute(
//                         //     builder: (_) => UserFormScreen(user: user),
//                         //   ),
//                         // );
//                         _refreshUsers();
//                       },
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.delete, color: Colors.red),
//                       onPressed: () => _deleteUser(user.id!),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           // await Navigator.push(
//           //   context,
//           //   MaterialPageRoute(builder: (_) => const UserFormScreen()),
//           // );
//           _refreshUsers();
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
