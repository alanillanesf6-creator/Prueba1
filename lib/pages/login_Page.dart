import 'package:flutter/material.dart';
import 'package:prueba1/services/auth_services.dart';
import 'registrar_page.dart'; 

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  // CONTROLADORES Y LÓGICA
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthServices _authService = AuthServices();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  late final AnimationController _animationController;
  late final AnimationController _floatController;
  late final AnimationController _pulseController;
  late final AnimationController _shakeController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _pulseAnimation;

  String _errorMessage = '';
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // PALETA DE COLORES MEJORADA
  static const Color colorBackground = Color(0xFFFEFCF1);
  static const Color colorPrimary = Color(0xFF0566B5);
  static const Color colorPrimaryLight = Color(0xFF4A90E2);
  static const Color colorPrimaryContainer = Color(0xFF68ABFF);
  static const Color colorSecondary = Color(0xFFA1FA49);
  static const Color colorSecondaryLight = Color(0xFFB8FF6E);
  static const Color colorSurfaceContainer = Color(0xFFF5F4E5);
  static const Color colorOnSurface = Color(0xFF37392C);
  static const Color colorOnSurfaceVariant = Color(0xFF646557);
  static const Color colorAccent = Color(0xFFFFB347);

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.2, 0.7, curve: Curves.easeOutCubic),
          ),
        );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 0.8, curve: Curves.elasticOut),
      ),
    );

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _animationController.forward();

    // Agregar listeners para animaciones de foco
    _emailFocusNode.addListener(_onFocusChange);
    _passwordFocusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {}); // Reconstruir para animaciones de foco
  }

  @override
  void dispose() {
    _animationController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    _shakeController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      body: Stack(
        children: [
          ..._buildAnimatedBackground(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // HEADER SECTION
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: Column(
                            children: [
                              _buildAnimatedLogo(),
                              const SizedBox(height: 16),
                              ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  colors: [colorPrimary, colorPrimaryLight],
                                ).createShader(bounds),
                                child: const Text(
                                  "EduAventura",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 52,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: -1.5,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              _buildDateTag(),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),

                      // FORM CONTAINER
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: SlideTransition(
                          position: _slideAnimation,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: colorSurfaceContainer.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: colorPrimary.withOpacity(0.1),
                                  blurRadius: 30,
                                  offset: const Offset(0, 10),
                                ),
                                if (_emailFocusNode.hasFocus ||
                                    _passwordFocusNode.hasFocus)
                                  BoxShadow(
                                    color: colorPrimary.withOpacity(0.2),
                                    blurRadius: 40,
                                    spreadRadius: 5,
                                    offset: const Offset(0, 15),
                                  ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel("Correo electrónico"),
                                _buildAnimatedTextField(
                                  controller: _emailController,
                                  focusNode: _emailFocusNode,
                                  hint: "tu@email.com",
                                  icon: Icons.email_outlined,
                                ),
                                const SizedBox(height: 24),
                                _buildLabel("Contraseña"),
                                _buildAnimatedTextField(
                                  controller: _passwordController,
                                  focusNode: _passwordFocusNode,
                                  hint: "••••••••",
                                  icon: Icons.lock_outline,
                                  isPassword: true,
                                ),
                                if (_errorMessage.isNotEmpty)
                                  _buildErrorWidget(),
                                const SizedBox(height: 32),
                                _buildAnimatedLoginButton(),

                                // --- BOTÓN PARA REGISTRARSE ---
                                const SizedBox(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      '¿No tienes cuenta? ',
                                      style: TextStyle(
                                        color: colorOnSurfaceVariant,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const RegistrarPage(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        'Regístrate aquí',
                                        style: TextStyle(
                                          color: colorPrimary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPER METHODS ---

  Widget _buildAnimatedLogo() {
    return GestureDetector(
      onTap: () {
        _pulseController.forward().then((_) => _pulseController.reverse());
      },
      child: AnimatedBuilder(
        animation: Listenable.merge([_floatController, _pulseController]),
        builder: (context, child) {
          return Transform.scale(
            scale: _pulseAnimation.value,
            child: Transform.translate(
              offset: Offset(0, _floatController.value * 10),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const RadialGradient(
                    colors: [colorSecondary, colorSecondaryLight],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colorSecondary.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  size: 50,
                  color: colorPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDateTag() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.rotate(
          angle: _floatController.value * 0.05,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorAccent.withOpacity(0.3),
                  colorAccent.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: colorAccent.withOpacity(0.5), width: 1),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today, size: 16, color: colorAccent),
                SizedBox(width: 8),
                Text(
                  "Marzo 2026",
                  style: TextStyle(
                    color: colorAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: colorOnSurface,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildAnimatedTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      margin: EdgeInsets.only(
        top: focusNode.hasFocus ? 2 : 0,
        bottom: focusNode.hasFocus ? 2 : 0,
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        obscureText: isPassword && !_isPasswordVisible,
        style: const TextStyle(
          color: colorOnSurface,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: focusNode.hasFocus
              ? Colors.white
              : Colors.white.withOpacity(0.9),
          prefixIcon: Icon(
            icon,
            color: focusNode.hasFocus ? colorPrimary : colorOnSurfaceVariant,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: focusNode.hasFocus
                        ? colorPrimary
                        : colorOnSurfaceVariant,
                  ),
                  onPressed: () =>
                      setState(() => _isPasswordVisible = !_isPasswordVisible),
                )
              : null,
          hintText: hint,
          hintStyle: TextStyle(
            color: colorOnSurfaceVariant.withOpacity(0.5),
            fontSize: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: colorOnSurfaceVariant.withOpacity(0.2),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: colorPrimary, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: _errorMessage.isNotEmpty ? 1.0 : 0.0,
      child: AnimatedBuilder(
        animation: _shakeController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              _shakeController.value *
                  10 *
                  (DateTime.now().millisecondsSinceEpoch % 2 == 0 ? 1 : -1),
              0,
            ),
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAnimatedLoginButton() {
    return AnimatedBuilder(
      animation: Listenable.merge([_pulseController, _floatController]),
      builder: (context, child) {
        return Transform.scale(
          scale: _isLoading ? 0.95 : (1.0 + _pulseAnimation.value * 0.02),
          child: SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: colorPrimary,
                foregroundColor: Colors.white,
                elevation: _isLoading ? 2 : 8,
                shadowColor: colorPrimary.withOpacity(0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                animationDuration: const Duration(milliseconds: 300),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Opacity(
                    opacity: _isLoading ? 0 : 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: _isLoading ? 16 : 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                          child: const Text("Comenzar Aventura"),
                        ),
                        const SizedBox(width: 8),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_isLoading)
                    const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 3,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildAnimatedBackground() {
    return [
      AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          return Positioned(
            top: -50 + _floatController.value * 20,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    colorPrimaryLight.withOpacity(0.15),
                    colorPrimaryLight.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      AnimatedBuilder(
        animation: _floatController,
        builder: (context, child) {
          return Positioned(
            bottom: -50 - _floatController.value * 20,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    colorSecondary.withOpacity(0.15),
                    colorSecondary.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      ...List.generate(8, (index) {
        return AnimatedBuilder(
          animation: _floatController,
          builder: (context, child) {
            return Positioned(
              top: 100 + (index * 80.0) + _floatController.value * 20,
              left: 50 + (index * 60.0) + _floatController.value * 10,
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: colorAccent.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            );
          },
        );
      }),
    ];
  }

  Future<void> _handleLogin() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final user = await _authService.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (user != null) {
        await _pulseController.forward();
        if (mounted) Navigator.pushReplacementNamed(context, '/home');
      } else {
        _shakeController.forward().then((_) => _shakeController.reverse());
        setState(() => _errorMessage = 'Credenciales incorrectas');
      }
    } catch (e) {
      _shakeController.forward().then((_) => _shakeController.reverse());
      setState(() => _errorMessage = 'Error de conexión');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
