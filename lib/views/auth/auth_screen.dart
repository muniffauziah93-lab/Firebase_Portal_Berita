import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLogin = true; 
  bool _isLoading = false;
  
  // Animation Controller untuk transisi konten (opsional, tapi memperhalus tampilan)
  late AnimationController _animationController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Fungsi untuk memicu animasi saat berganti mode
  void _toggleMode() {
    _animationController.reverse().then((_) {
      setState(() {
        _isLogin = !_isLogin; 
        _passwordController.clear(); 
      });
      _animationController.forward();
    });
  }

  Future<void> _submitAuthForm(AuthService authService) async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan Password tidak boleh kosong!')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    String? errorMessage;
    if (_isLogin) {
      errorMessage = await authService.signIn(email, password);
    } else {
      errorMessage = await authService.signUp(email, password);
    }
    if (errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $errorMessage')),
      );
    } else if (!_isLogin) {
      await authService.signOut(); 
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pendaftaran Berhasil! Silakan Login.')),
      );
      _toggleMode(); 
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Header dan Logo/Icon (Desain Lebih Menonjol)
              Icon(
                Icons.public, // Menggunakan icon Globe sebagai logo Portal Berita
                size: 80,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 20),
              
              Text(
                _isLogin ? 'Akses Portal Berita' : 'Bergabung Sekarang',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontSize: 30, 
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                _isLogin ? 'Masukkan kredensial Anda' : 'Buat akun dalam hitungan detik',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 40),

              // 2. Form dalam Card yang Diperhalus
              FadeTransition( // Menerapkan animasi opasitas
                opacity: _opacityAnimation,
                child: Card(
                  elevation: 0, // Mengurangi elevation untuk tampilan flat
                  color: Colors.white, // Latar belakang putih
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.grey.shade200, width: 1), // Border tipis
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        // Field Email (Desain input field sudah diatur di main.dart)
                        TextField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 15),
                        // Field Password
                        TextField(
                          controller: _passwordController,
                          decoration: const InputDecoration(
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock_outline),
                          ),
                          obscureText: true,
                        ),
                        const SizedBox(height: 30),
                        
                        // Tombol Utama
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: _isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: theme.colorScheme.primary,
                                      foregroundColor: Colors.white,
                                      elevation: 3, // Tetap berikan sedikit bayangan pada tombol
                                  ),
                                  onPressed: () => _submitAuthForm(authService),
                                  child: Text(_isLogin ? 'LOGIN' : 'DAFTAR', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 3. Tombol Toggle Mode (Beralih Login/Register)
              TextButton(
                onPressed: _isLoading ? null : _toggleMode,
                child: Text(
                  _isLogin ? 'Belum punya akun? DAFTAR SEKARANG' : 'Sudah punya akun? LOGIN DI SINI',
                  style: TextStyle(
                    color: theme.colorScheme.secondary, 
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline, // Menambahkan garis bawah
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}