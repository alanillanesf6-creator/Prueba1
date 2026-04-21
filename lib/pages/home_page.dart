import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:prueba1/pages/nino_dashboard.dart';
import 'package:prueba1/pages/padre_dashboard.dart';
import 'package:prueba1/pages/docente_dashboard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  // --- PALETA DE COLORES (MEJORADA CON TONOS PASTEL) ---
  final Color bgBackground = const Color(0xFFFEFCF1);
  final Color colorPrimary = const Color(0xFF0566B5);
  final Color colorNino = const Color(0xFFB7DEFF);
  final Color colorPadre = const Color(0xFFE1FFB8);
  final Color colorDocente = const Color(0xFFFFE5B8);
  final Color colorOnSurface = const Color(0xFF37392C);
  final Color colorOnSurfaceVariant = const Color(0xFF646557);

  final Color onNino = const Color(0xFF003B71);
  final Color onPadre = const Color(0xFF2E5A00);
  final Color onDocente = const Color(0xFF6B4300);

  late final AnimationController _fadeController;
  late final AnimationController _slideController;
  late final AnimationController _pulseController;
  late final AnimationController _floatingController;
  late final AnimationController _helpIconController;
  late final AnimationController _logoutIconController;

  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _pulseAnimation;
  late final Animation<double> _helpRotation;
  late final Animation<double> _logoutRotation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _floatingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _helpIconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _logoutIconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _helpRotation = Tween<double>(begin: 0.0, end: 0.1).animate(
      CurvedAnimation(parent: _helpIconController, curve: Curves.easeOutBack),
    );

    _logoutRotation = Tween<double>(begin: 0.0, end: -0.1).animate(
      CurvedAnimation(parent: _logoutIconController, curve: Curves.easeOutBack),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pulseController.dispose();
    _floatingController.dispose();
    _helpIconController.dispose();
    _logoutIconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: TweenAnimationBuilder(
          duration: const Duration(milliseconds: 1500),
          tween: Tween<double>(begin: 0, end: 1),
          builder: (context, double value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 10 * (1 - value)),
                child: Text(
                  "EduAventura",
                  style: TextStyle(
                    color: colorPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 22 + (2 * value),
                    letterSpacing: 0.5,
                    shadows: [
                      Shadow(
                        color: colorPrimary.withOpacity(0.3 * value),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        actions: [
          // Icono de ayuda con rotación al presionar
          MouseRegion(
            onEnter: (_) => _helpIconController.forward(),
            onExit: (_) => _helpIconController.reverse(),
            child: AnimatedBuilder(
              animation: _helpIconController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _helpRotation.value,
                  child: IconButton(
                    icon: Icon(
                      Icons.help_outline,
                      color: colorOnSurfaceVariant,
                    ),
                    onPressed: () {
                      _showHelpDialog(context);
                    },
                  ),
                );
              },
            ),
          ),
          // Icono de logout con rotación inversa
          MouseRegion(
            onEnter: (_) => _logoutIconController.forward(),
            onExit: (_) => _logoutIconController.reverse(),
            child: AnimatedBuilder(
              animation: _logoutIconController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _logoutRotation.value,
                  child: IconButton(
                    icon: const Icon(Icons.logout, color: Colors.redAccent),
                    onPressed: () {
                      FirebaseAuth.instance.signOut();
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          // Círculos de fondo animados y más sutiles
          AnimatedBuilder(
            animation: _floatingController,
            builder: (context, child) {
              return Positioned(
                top: -120 + (_floatingController.value * 20),
                right: -100 - (_floatingController.value * 15),
                child: _buildBlurCircle(colorNino.withOpacity(0.15), 320),
              );
            },
          ),
          AnimatedBuilder(
            animation: _floatingController,
            builder: (context, child) {
              return Positioned(
                bottom: -120 + (_floatingController.value * 20),
                left: -100 - (_floatingController.value * 15),
                child: _buildBlurCircle(colorDocente.withOpacity(0.15), 320),
              );
            },
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.3,
            left: -50,
            child: _buildBlurCircle(colorPadre.withOpacity(0.1), 200),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [colorPrimary, colorNino],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            child: Text(
                              "¡Hola!",
                              style: TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1.0,
                                shadows: [
                                  Shadow(
                                    color: colorPrimary.withOpacity(0.3),
                                    blurRadius: 12,
                                    offset: const Offset(2, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "¿Quién va a jugar hoy?",
                            style: TextStyle(
                              fontSize: 20,
                              color: colorOnSurfaceVariant,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),

                  // BOTÓN NIÑO con animación escalonada
                  _buildAnimatedBentoButton(
                    context,
                    title: "Soy Niño",
                    icon: Icons.rocket_launch,
                    bgColor: colorNino,
                    textColor: onNino,
                    delay: 0,
                  ),
                  const SizedBox(height: 20),

                  // BOTÓN PADRE
                  _buildAnimatedBentoButton(
                    context,
                    title: "Soy Padre",
                    icon: Icons.people_alt,
                    bgColor: colorPadre,
                    textColor: onPadre,
                    delay: 100,
                  ),
                  const SizedBox(height: 20),

                  // BOTÓN DOCENTE
                  _buildAnimatedBentoButton(
                    context,
                    title: "Soy Docente",
                    icon: Icons.menu_book,
                    bgColor: colorDocente,
                    textColor: onDocente,
                    delay: 200,
                  ),

                  const SizedBox(height: 60),

                  // Iconos decorativos inferiores animados
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnimatedFooterIcon(
                        Icons.star_rounded,
                        colorPrimary.withOpacity(0.3),
                      ),
                      const SizedBox(width: 24),
                      _buildAnimatedFooterIcon(
                        Icons.cloud_rounded,
                        colorPadre.withOpacity(0.4),
                      ),
                      const SizedBox(width: 24),
                      _buildAnimatedFooterIcon(
                        Icons.favorite_rounded,
                        colorDocente.withOpacity(0.4),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS DE APOYO MEJORADOS ---

  Widget _buildAnimatedBentoButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color bgColor,
    required Color textColor,
    required int delay,
  }) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + delay),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: Transform.scale(
              scale: 0.9 + (0.1 * value),
              child: _buildBentoButton(
                context,
                title: title,
                icon: icon,
                bgColor: bgColor,
                textColor: textColor,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBentoButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color bgColor,
    required Color textColor,
  }) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Container(
            width: double.infinity,
            height: 140,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [bgColor, bgColor.withOpacity(0.7)],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: bgColor.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                  spreadRadius: 2,
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.4),
                width: 2,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () {
                  _navigateWithAnimation(context, title);
                },
                splashColor: Colors.white.withOpacity(0.2),
                highlightColor: Colors.white.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.4),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.6),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(icon, color: textColor, size: 42),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                            shadows: [
                              Shadow(
                                color: Colors.white.withOpacity(0.3),
                                blurRadius: 4,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: textColor.withOpacity(0.8),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBlurCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 40, spreadRadius: 10)],
      ),
    );
  }

  Widget _buildAnimatedFooterIcon(IconData icon, Color color) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 2000),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.elasticOut,
      builder: (context, double value, child) {
        return Transform.scale(
          scale: 0.5 + (0.5 * value),
          child: Icon(icon, color: color, size: 32),
        );
      },
    );
  }

  void _navigateWithAnimation(BuildContext context, String title) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          if (title == "Soy Niño") {
            return const NinoDashboard();
          } else if (title == "Soy Padre") {
            return const PadreDashboard();
          } else {
            return const DocenteDashboard();
          }
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: bgBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Text(
          "¿Necesitas ayuda?",
          style: TextStyle(color: colorPrimary, fontWeight: FontWeight.w800),
        ),
        content: Text(
          "Selecciona quién eres para comenzar tu aventura educativa.\n\n"
          "• Soy Niño: Accede a juegos y actividades\n"
          "• Soy Padre: Gestiona el progreso de tus hijos\n"
          "• Soy Docente: Administra tu clase y contenido",
          style: TextStyle(color: colorOnSurfaceVariant, fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: colorPrimary),
            child: const Text("Entendido"),
          ),
        ],
      ),
    );
  }
}
