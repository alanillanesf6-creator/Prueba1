import 'package:flutter/material.dart';
import 'package:prueba1/services/auth_services.dart';
import 'package:prueba1/pages/vault_page.dart'; // Importamos la bóveda
import 'package:prueba1/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  bool isLightOn = false;
  late AnimationController _animationController;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _toggleLamp() {
    setState(() {
      isLightOn = !isLightOn;
      if (isLightOn) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _handleLogin() async {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError("Por favor, llena todos los campos.");
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Validamos en Firebase
      final authService = AuthService();
      await authService.signInWithEmail(email, password);

      if (!mounted) return;

      // 2. Mostramos tu mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "¡Conexión exitosa!",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.yellow[700],
          duration: const Duration(
            seconds: 1,
          ), // Dura poquito para no molestar en la otra pantalla
        ),
      );

      // 3. ¡EL SALTO! Cambiamos a la pantalla VaultPage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const VaultPage()),
      );
    } catch (e) {
      _showError(e.toString().replaceAll("Exception: ", ""));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.red[900],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isLightOn
        ? const Color(0xFF2C2C2C)
        : const Color(0xFF121212);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // Resplandor
                Positioned(
                  top: 50,
                  child: AnimatedOpacity(
                    opacity: isLightOn ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      width: 400,
                      height: 400,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.yellow.withOpacity(0.25),
                            Colors.transparent,
                          ],
                          stops: const [0.1, 0.8],
                        ),
                      ),
                    ),
                  ),
                ),

                // Lámpara
                Positioned(
                  top: 40,
                  child: Column(
                    children: [
                      CustomPaint(
                        size: const Size(160, 120),
                        painter: LampPainter(isLightOn: isLightOn),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onVerticalDragEnd: (_) => _toggleLamp(),
                        onTap: _toggleLamp,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 10,
                          ),
                          child: Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                height: isLightOn ? 40 : 80,
                                width: 4,
                                decoration: BoxDecoration(
                                  color: Colors.grey[500],
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  shape: BoxShape.circle,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 4,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Formulario
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutBack,
                  top: isLightOn ? 270.0 : 310.0,
                  child: AnimatedOpacity(
                    opacity: isLightOn ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: IgnorePointer(
                      ignoring: !isLightOn,
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        constraints: const BoxConstraints(maxWidth: 400),
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.05),
                          ),
                          boxShadow: [
                            if (isLightOn)
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              "Acceso Criptográfico",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 30),
                            _buildTextField(
                              Icons.email_outlined,
                              "Correo electrónico",
                              _emailController,
                            ),
                            const SizedBox(height: 15),
                            _buildTextField(
                              Icons.lock_outline,
                              "Contraseña",
                              _passwordController,
                              isPassword: true,
                            ),
                            const SizedBox(height: 30),

                            // Botón con estado de carga
                            _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.yellow,
                                  )
                                : ElevatedButton(
                                    onPressed: _handleLogin,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.yellow[700],
                                      foregroundColor: Colors.black,
                                      minimumSize: const Size(
                                        double.infinity,
                                        55,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: const Text(
                                      "INGRESAR",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.5,
                                      ),
                                    ),
                                  ),

                            const SizedBox(height: 15),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const RegisterPage(),
                                  ),
                                );
                              },
                              child: Text(
                                "¿Nuevo aquí? Regístrate",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    IconData icon,
    String hint,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white54),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        filled: true,
        fillColor: Colors.black.withOpacity(0.4),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class LampPainter extends CustomPainter {
  final bool isLightOn;
  LampPainter({required this.isLightOn});

  @override
  void paint(Canvas canvas, Size size) {
    final topPaint = Paint()..color = Colors.grey[800]!;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.4, 0, size.width * 0.2, 10),
        const Radius.circular(5),
      ),
      topPaint,
    );
    final shadePaint = Paint()
      ..color = isLightOn ? Colors.grey[100]! : Colors.grey[800]!;
    final path = Path();
    path.moveTo(size.width * 0.25, 10);
    path.lineTo(size.width * 0.75, 10);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawShadow(path, Colors.black, 4, true);
    canvas.drawPath(path, shadePaint);
    final bulbPaint = Paint()
      ..color = isLightOn ? Colors.yellow[200]! : Colors.grey[700]!;
    canvas.drawCircle(Offset(size.width / 2, size.height - 5), 18, bulbPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
