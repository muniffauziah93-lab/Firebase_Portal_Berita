import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authService = Provider.of<AuthService>(context, listen: false);
      _nameController.text = authService.currentUser?.displayName ?? '';
    });
  }

  // U: Update Display Name
  Future<void> _updateProfile(AuthService authService) async {
    final newName = _nameController.text.trim();
    if (newName.isNotEmpty) {
      final errorMessage = await authService.updateDisplayName(newName);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage ?? 'Nama berhasil diperbarui!'),
          backgroundColor: errorMessage == null ? Colors.green : Colors.red,
        ),
      );
      
      // LOGIKA NAVIGASI UPDATE -> HOME
      if (errorMessage == null) {
        // Kembali ke menu utama (HomeScreen)
        Navigator.pop(context); 
      }
    }
  }

  // D: Delete Account
  Future<void> _deleteAccount(AuthService authService) async {
     bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Akun'),
        content: const Text('Apakah Anda yakin ingin menghapus akun Anda? Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'), style: TextButton.styleFrom(foregroundColor: Colors.red)),
        ],
      ),
    );

    if (confirm == true) {
      final errorMessage = await authService.deleteAccount();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage ?? 'Akun berhasil dihapus!'),
          backgroundColor: errorMessage == null ? Colors.green : Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Profil'),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // R: Read (Tampilan Data Profil)
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: theme.colorScheme.secondary,
                  child: Text(
                    user?.displayName?.substring(0, 1).toUpperCase() ?? user?.email?.substring(0, 1).toUpperCase() ?? 'P',
                    style: const TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  user?.displayName ?? 'Nama Belum Diatur',
                  style: theme.textTheme.headlineSmall,
                ),
                Text(
                  user?.email ?? 'Email tidak tersedia',
                  style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const Divider(height: 40),

          // U: Update (Formulir Update)
          Text(
            'Ubah Informasi Akun',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 15),
          
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Tampilan Baru',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan Perubahan Nama'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.secondary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => _updateProfile(authService),
                  ),
                ],
              ),
            ),
          ),
          
          const Divider(height: 40),

          // D: Delete (Hapus Akun)
          Text(
            'Zona Berbahaya',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 15),

          OutlinedButton.icon(
            icon: const Icon(Icons.delete_forever),
            label: const Text('Hapus Akun Permanen'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red.shade700,
              side: BorderSide(color: Colors.red.shade700, width: 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: () => _deleteAccount(authService),
          ),
        ],
      ),
    );
  }
}