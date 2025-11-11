import '../models/user.dart';
import '../models/role.dart';
import '../models/permission.dart';

// --- In-Memory Data Store ---
// In a real application, this data would be fetched from a database.

final _permissions = {
  'manage_orders': Permission(resource: 'orders', action: 'MANAGE'),
  'read_products': Permission(resource: 'products', action: 'READ'),
  'write_products': Permission(resource: 'products', action: 'WRITE'),
};

final _roles = {
  '1': Role(
    id: '1',
    name: 'admin',
    permissions: [
      _permissions['manage_orders']!,
      _permissions['read_products']!,
      _permissions['write_products']!,
    ],
  ),
  '2': Role(
    id: '2',
    name: 'viewer',
    permissions: [_permissions['read_products']!],
  ),
};

final users = [
  User(
    id: '1',
    username: 'admin',
    passwordHash: r'$2a$10$jisyE7oILsv4IAaMiA/Kf.YuMZhOp.JMHohbvnzxCSMNnbFWCzmZW', // password
    roleIds: ['1'],
  ),
  User(
    id: '2',
    username: 'viewer',
    passwordHash: r'$2a$10$jisyE7oILsv4IAaMiA/Kf.YuMZhOp.JMHohbvnzxCSMNnbFWCzmZW', // password
    roleIds: ['2'],
  ),
];

// Function to find a role by its ID.
Role? getRoleById(String id) => _roles[id];
