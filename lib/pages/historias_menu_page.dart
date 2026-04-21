import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

// --- MODELO DE DATOS ---
class Historia {
  final String titulo;
  final String portadaUrl;
  final List<String> paginas;

  Historia({
    required this.titulo,
    required this.portadaUrl,
    required this.paginas,
  });
}

// --- DATOS DE PRUEBA (Textos cortos y positivos) ---
final List<Historia> misHistorias = [
  Historia(
    titulo: 'El León Valiente',
    portadaUrl: '🦁',
    paginas: [
      'Había una vez un león muy pequeño.',
      'Él pensaba que no podía rugir fuerte.',
      'Un día, su amigo el mono necesitó ayuda.',
      'El león respiró hondo y dio un gran rugido.',
      '¡Descubrió que la valentía está en el corazón!',
    ],
  ),
  Historia(
    titulo: 'La Estrella Curiosa',
    portadaUrl: '⭐',
    paginas: [
      'Arriba en el cielo vivía una estrellita.',
      'Le encantaba mirar hacia la Tierra.',
      'Quería saber de qué color eran las flores.',
      'Una nube amable le bajó en un rayito de luz.',
      '¡Las flores eran tan hermosas como ella!',
    ],
  ),
];

// -----------------------------------------------------------------------------
// PANTALLA 1: MENÚ DE HISTORIAS
// -----------------------------------------------------------------------------
class HistoriasMenuPage extends StatelessWidget {
  const HistoriasMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFEFCF1),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF2C3E50),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Historias Mágicas',
            style: TextStyle(
              color: Color(0xFF2C3E50),
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: misHistorias.length,
          itemBuilder: (context, index) {
            final historia = misHistorias[index];
            return _buildHistoriaCard(context, historia);
          },
        ),
      ),
    );
  }

  Widget _buildHistoriaCard(BuildContext context, Historia historia) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HistoriaReaderPage(historia: historia),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      historia.portadaUrl,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        historia.titulo,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE082),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          '¡Leer ahora!',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD84315),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// PANTALLA 2: LECTOR DE LA HISTORIA (Paginado con Voz)
// -----------------------------------------------------------------------------
class HistoriaReaderPage extends StatefulWidget {
  final Historia historia;

  const HistoriaReaderPage({super.key, required this.historia});

  @override
  State<HistoriaReaderPage> createState() => _HistoriaReaderPageState();
}

class _HistoriaReaderPageState extends State<HistoriaReaderPage> {
  final PageController _pageController = PageController();
  int _paginaActual = 0;
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _configurarVoz();
  }

  // --- CONFIGURACIÓN DE VOZ ADAPTADA PARA WEB ---
  Future<void> _configurarVoz() async {
    // 1. Forzar volumen al máximo (crucial para Web)
    await flutterTts.setVolume(1.0);

    // 2. Velocidad: en web a veces falla si es muy baja, 0.8 a 1.0 es más seguro
    await flutterTts.setSpeechRate(0.8);
    await flutterTts.setPitch(1.0);

    // 3. Idioma: Manejo de error si el navegador no tiene el acento específico
    try {
      await flutterTts.setLanguage("es-ES");
    } catch (e) {
      print("Nota: El navegador usará su voz por defecto en español.");
    }
  }

  @override
  void dispose() {
    flutterTts.stop();
    _pageController.dispose();
    super.dispose();
  }

  void _siguientePagina() {
    flutterTts.stop();
    if (_paginaActual < widget.historia.paginas.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  // --- REPRODUCCIÓN ADAPTADA PARA WEB ---
  Future<void> _reproducirAudio(String texto) async {
    print("Intentando reproducir en web: $texto");

    await flutterTts.stop();

    // Forzamos el volumen de nuevo justo antes de hablar
    await flutterTts.setVolume(1.0);
    var result = await flutterTts.speak(texto);

    print("Resultado del reproductor: $result");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        title: Text(
          'Página ${_paginaActual + 1} de ${widget.historia.paginas.length}',
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
        centerTitle: true,
      ),
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            _paginaActual = index;
          });
        },
        itemCount: widget.historia.paginas.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.historia.portadaUrl,
                  style: const TextStyle(fontSize: 100),
                ),
                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE0E0E0),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    widget.historia.paginas[index],
                    style: const TextStyle(
                      fontSize: 28,
                      height: 1.5,
                      letterSpacing: 1.2,
                      color: Color(0xFF2C3E50),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 40),

                // Botón de Escuchar
                ElevatedButton.icon(
                  onPressed: () =>
                      _reproducirAudio(widget.historia.paginas[index]),
                  icon: const Icon(Icons.volume_up_rounded, size: 30),
                  label: const Text('Escuchar', style: TextStyle(fontSize: 20)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF81C784),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ElevatedButton(
            onPressed: _siguientePagina,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3498DB),
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 0,
            ),
            child: Text(
              _paginaActual == widget.historia.paginas.length - 1
                  ? '¡Terminar Historia!'
                  : 'Siguiente Página',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
