import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'dart:convert';

class VaultPage extends StatefulWidget {
  const VaultPage({super.key});

  @override
  State<VaultPage> createState() => _VaultPageState();
}

class _VaultPageState extends State<VaultPage> {
  // --- PALETA DE COLORES LULUSCRIPT ---
  final Color kGold = const Color(0xFFFFD700);
  final Color kPurple = const Color(0xFF8A2BE2);
  final Color kBg = const Color(0xFF080808);
  final Color kGlass = Colors.white.withOpacity(0.05);

  // --- ESTADOS Y CONTROLADORES ---
  final TextEditingController _controller = TextEditingController();
  String _resultado = "SISTEMA LISTO...";
  String _metodo = "Base64";
  bool _estaCifrando = false;

  final List<String> _opciones = [
    "Base64",
    "Cifrado César",
    "Lulu-XOR (Seguro)",
    "Reversa",
  ];

  // --- MOTOR CRIPTOGRÁFICO LULUSCRIPT ---
  void _operar(bool esEncriptar) async {
    if (_controller.text.isEmpty) {
      _toast("Error: Entrada vacía");
      return;
    }

    setState(() => _estaCifrando = true);
    await Future.delayed(
      const Duration(milliseconds: 800),
    ); // Simulación de carga

    String texto = _controller.text;
    String finalRes = "";

    try {
      switch (_metodo) {
        case "Base64":
          finalRes = esEncriptar
              ? base64Encode(utf8.encode(texto))
              : utf8.decode(base64Decode(texto));
          break;
        case "Cifrado César":
          int mov = esEncriptar ? 5 : -5;
          finalRes = texto.runes
              .map((r) => String.fromCharCode(r + mov))
              .join();
          break;
        case "Lulu-XOR (Seguro)":
          // Algoritmo XOR simple con clave 'LULU'
          final String key = "LULU";
          finalRes = List.generate(texto.length, (i) {
            return String.fromCharCode(
              texto.codeUnitAt(i) ^ key.codeUnitAt(i % key.length),
            );
          }).join();
          break;
        case "Reversa":
          finalRes = texto.split('').reversed.join();
          break;
      }
      setState(() => _resultado = finalRes);
    } catch (e) {
      setState(() => _resultado = "ERROR: Formato no compatible");
    } finally {
      setState(() => _estaCifrando = false);
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: kPurple,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: Stack(
        children: [
          _buildDisenoFondo(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildHeader(),
                  const SizedBox(height: 40),
                  _buildCajaEntrada(),
                  const SizedBox(height: 25),
                  _buildSelector(),
                  const SizedBox(height: 25),
                  _buildBotones(),
                  const SizedBox(height: 40),
                  _buildCajaSalida(),
                ],
              ),
            ),
          ),
          _buildCustomAppBar(),
        ],
      ),
    );
  }

  // --- WIDGETS DE DISEÑO ---

  Widget _buildHeader() => Column(
    children: [
      Text(
        "LULUSCRIPT",
        style: TextStyle(
          color: kGold,
          fontSize: 42,
          fontWeight: FontWeight.w900,
          letterSpacing: 8,
          shadows: [Shadow(color: kGold.withOpacity(0.5), blurRadius: 20)],
        ),
      ),
      Text(
        "CRYPTO ENGINE v3.0",
        style: TextStyle(
          color: kPurple,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    ],
  );

  Widget _buildCajaEntrada() => _glassPanel(
    child: TextField(
      controller: _controller,
      maxLines: 5,
      style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
      decoration: InputDecoration(
        hintText: "Escribe el mensaje a procesar...",
        hintStyle: const TextStyle(color: Colors.white24),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.all(20),
        suffixIcon: Icon(Icons.security, color: kGold.withOpacity(0.3)),
      ),
    ),
  );

  Widget _buildSelector() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    decoration: BoxDecoration(
      color: kGlass,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: kGold.withOpacity(0.2)),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _metodo,
        dropdownColor: const Color(0xFF1A1A1A),
        items: _opciones
            .map(
              (m) => DropdownMenuItem(
                value: m,
                child: Text(
                  m,
                  style: TextStyle(color: kGold, fontWeight: FontWeight.bold),
                ),
              ),
            )
            .toList(),
        onChanged: (v) => setState(() => _metodo = v!),
      ),
    ),
  );

  Widget _buildBotones() => Row(
    children: [
      Expanded(
        child: _btnPrincipal(
          "ENCRIPTAR",
          kGold,
          Colors.black,
          () => _operar(true),
        ),
      ),
      const SizedBox(width: 15),
      Expanded(
        child: _btnPrincipal(
          "DECRIPTAR",
          Colors.transparent,
          kGold,
          () => _operar(false),
          isOutlined: true,
        ),
      ),
    ],
  );

  Widget _btnPrincipal(
    String label,
    Color bg,
    Color txt,
    VoidCallback action, {
    bool isOutlined = false,
  }) {
    return GestureDetector(
      onTap: action,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 55,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: isOutlined ? Border.all(color: txt.withOpacity(0.5)) : null,
          boxShadow: isOutlined
              ? []
              : [
                  BoxShadow(
                    color: bg.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: txt,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCajaSalida() => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(height: 1, width: 50, color: kPurple.withOpacity(0.3)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "RESULTADO SEGURO",
              style: TextStyle(
                color: Colors.white38,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(height: 1, width: 50, color: kPurple.withOpacity(0.3)),
        ],
      ),
      const SizedBox(height: 20),
      _glassPanel(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            if (_estaCifrando)
              const CircularProgressIndicator(color: Colors.yellow)
            else
              SelectableText(
                _resultado,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kGold,
                  fontSize: 18,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 20),
            IconButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: _resultado));
                _toast("Copiado al portapapeles");
              },
              icon: Icon(Icons.copy_rounded, color: kPurple),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _buildCustomAppBar() => Positioned(
    top: 0,
    left: 0,
    right: 0,
    child: ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          color: Colors.black.withOpacity(0.7),
          child: SafeArea(
            bottom: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.auto_fix_high, color: kGold, size: 20),
                const Text(
                  "LULUSCRIPT SYSTEM",
                  style: TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
                const Icon(Icons.circle, color: Colors.greenAccent, size: 8),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildDisenoFondo() => Stack(
    children: [
      Positioned(top: 100, right: -50, child: _glow(kPurple.withOpacity(0.2))),
      Positioned(bottom: 100, left: -50, child: _glow(kGold.withOpacity(0.1))),
    ],
  );

  Widget _glow(Color c) => Container(
    width: 300,
    height: 300,
    decoration: BoxDecoration(shape: BoxShape.circle, color: c),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
      child: Container(),
    ),
  );

  Widget _glassPanel({required Widget child, EdgeInsets? padding}) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: kGlass,
      borderRadius: BorderRadius.circular(25),
      border: Border.all(color: Colors.white.withOpacity(0.1)),
    ),
    child: child,
  );
}
