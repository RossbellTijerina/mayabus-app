import 'package:flutter/material.dart';

void main() {
  runApp(const MayaBusApp());
}

// ============================================================================
// MODELOS DE DATOS DE EJEMPLO (SIN BACKEND)
// ============================================================================
class BusRoute {
  final String code;
  final String name;
  final String description;
  final String category;
  final String eta;
  final String fare;
  final bool accessible;
  final bool hasAc;
  final List<RouteStop> stops;

  const BusRoute({
    required this.code,
    required this.name,
    required this.description,
    required this.category,
    required this.eta,
    required this.fare,
    required this.accessible,
    required this.hasAc,
    required this.stops,
  });
}

class RouteStop {
  final String name;
  final String timeLabel;
  final bool isCurrent;
  final bool isPassed;

  const RouteStop({
    required this.name,
    required this.timeLabel,
    this.isCurrent = false,
    this.isPassed = false,
  });
}

class SmartStopData {
  final String id;
  final String name;
  final String espStatus;
  final BusRoute nextBus;
  final List<BusRoute> routes;

  const SmartStopData({
    required this.id,
    required this.name,
    required this.espStatus,
    required this.nextBus,
    required this.routes,
  });
}

const List<BusRoute> mockRoutes = [
  BusRoute(
    code: 'R-1',
    name: 'Zona Hotelera',
    description: 'Av. Tulum → Blvd. Kukulcán',
    category: 'Zona Hotelera',
    eta: '3 min',
    fare: '\$12 MXN',
    accessible: true,
    hasAc: true,
    stops: [
      RouteStop(name: 'Crucero', timeLabel: 'Pasó hace 4 min', isPassed: true),
      RouteStop(name: 'Parada Av. Tulum', timeLabel: 'Camión aquí', isCurrent: true),
      RouteStop(name: 'Plaza Las Américas', timeLabel: 'En 4 min'),
      RouteStop(name: 'Entrada Zona Hotelera', timeLabel: 'En 9 min'),
      RouteStop(name: 'Playa Tortugas', timeLabel: 'En 16 min'),
    ],
  ),
  BusRoute(
    code: 'R-2',
    name: 'Plaza Las Américas',
    description: 'Crucero → Av. Bonampak',
    category: 'Centro',
    eta: '7 min',
    fare: '\$10 MXN',
    accessible: true,
    hasAc: true,
    stops: [
      RouteStop(name: 'Mercado 28', timeLabel: 'Pasó hace 2 min', isPassed: true),
      RouteStop(name: 'Parada Av. Tulum', timeLabel: 'Camión cerca', isCurrent: true),
      RouteStop(name: 'Plaza Las Américas', timeLabel: 'En 7 min'),
      RouteStop(name: 'Malecón Tajamar', timeLabel: 'En 12 min'),
    ],
  ),
  BusRoute(
    code: 'R-15',
    name: 'UPQROO',
    description: 'Av. Kabah → Arco Norte',
    category: 'Universidades',
    eta: '11 min',
    fare: '\$10 MXN',
    accessible: true,
    hasAc: false,
    stops: [
      RouteStop(name: 'Crucero', timeLabel: 'Pasó hace 5 min', isPassed: true),
      RouteStop(name: 'Av. Kabah', timeLabel: 'Camión aquí', isCurrent: true),
      RouteStop(name: 'Av. Arco Norte', timeLabel: 'En 8 min'),
      RouteStop(name: 'UPQROO Campus Cancún', timeLabel: 'En 14 min'),
    ],
  ),
];

final List<SmartStopData> mockStops = [
  SmartStopData(
    id: 'QR-CUN-01',
    name: 'Parada Av. Tulum',
    espStatus: 'QR / NFC · ESP32 Conectado',
    nextBus: mockRoutes[0],
    routes: mockRoutes,
  ),
  SmartStopData(
    id: 'QR-CUN-02',
    name: 'Parada El Crucero',
    espStatus: 'QR / NFC · ESP32 Conectado',
    nextBus: mockRoutes[1],
    routes: [mockRoutes[1], mockRoutes[2], mockRoutes[0]],
  ),
  SmartStopData(
    id: 'QR-CUN-03',
    name: 'Parada UPQROO',
    espStatus: 'QR / NFC · ESP32 Conectado',
    nextBus: mockRoutes[2],
    routes: [mockRoutes[2], mockRoutes[1]],
  ),
];

// ============================================================================
// PALETA DE COLORES WCAG 2.2 AA + MODO ALTO CONTRASTE
// ============================================================================
class MayaColors {
  final bool highContrast;
  const MayaColors(this.highContrast);

  Color get primary => highContrast ? const Color(0xFF000000) : const Color(0xFF004E64);
  Color get secondary => highContrast ? const Color(0xFFFFD60A) : const Color(0xFF007F91);
  Color get accent => highContrast ? const Color(0xFFFFD60A) : const Color(0xFFB45309);
  Color get accentText => highContrast ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
  Color get background => highContrast ? const Color(0xFF000000) : const Color(0xFFF8FAFC);
  Color get surface => highContrast ? const Color(0xFF121212) : const Color(0xFFFFFFFF);
  Color get textPrimary => highContrast ? const Color(0xFFFFFFFF) : const Color(0xFF0F172A);
  Color get textSecondary => highContrast ? const Color(0xFFE2E8F0) : const Color(0xFF475569);
  Color get border => highContrast ? const Color(0xFFFFD60A) : const Color(0xFFCBD5E1);
  Color get activePill => highContrast ? const Color(0xFF332B00) : const Color(0xFFE0F2F1);
}

// ============================================================================
// APLICACIÓN PRINCIPAL
// ============================================================================
class MayaBusApp extends StatefulWidget {
  const MayaBusApp({super.key});

  @override
  State<MayaBusApp> createState() => _MayaBusAppState();
}

class _MayaBusAppState extends State<MayaBusApp> {
  int _currentIndex = 0;
  bool _highContrast = false;
  bool _largeText = false;
  bool _autoVoice = true;
  bool _isEnglish = false;
  SmartStopData _activeStop = mockStops[0];

  void _toggleLanguage() => setState(() => _isEnglish = !_isEnglish);

  void _announceVoice(BuildContext context, String message) {
    final c = MayaColors(_highContrast);
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: _highContrast ? const Color(0xFFFFD60A) : const Color(0xFF004E64),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Icon(Icons.volume_up, color: _highContrast ? Colors.black : Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: _highContrast ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: _largeText ? 17 : 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = MayaColors(_highContrast);

    return MaterialApp(
      title: 'MAYABUS',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_largeText ? 1.25 : 1.0),
          ),
          child: child!,
        );
      },
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: c.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF004E64),
          brightness: _highContrast ? Brightness.dark : Brightness.light,
        ),
      ),
      home: Builder(
        builder: (innerContext) {
          final screens = [
            HomeScreen(
              colors: c,
              isEnglish: _isEnglish,
              onToggleLanguage: _toggleLanguage,
              onOpenRoute: (route) => _openRouteDetail(innerContext, route),
              onGoToQr: () => setState(() => _currentIndex = 2),
            ),
            RoutesScreen(
              colors: c,
              isEnglish: _isEnglish,
              onToggleLanguage: _toggleLanguage,
              onOpenRoute: (route) => _openRouteDetail(innerContext, route),
            ),
            SmartStopScreen(
              colors: c,
              isEnglish: _isEnglish,
              stop: _activeStop,
              onPlayVoice: () {
                final msg = _isEnglish
                    ? 'Voice announcement: Route ${_activeStop.nextBus.code} to ${_activeStop.nextBus.name} arrives in ${_activeStop.nextBus.eta}.'
                    : 'Anuncio por voz: Ruta ${_activeStop.nextBus.code} destino ${_activeStop.nextBus.name} llega en ${_activeStop.nextBus.eta}.';
                _announceVoice(innerContext, msg);
              },
              onScanNewStop: () => _openQrScannerModal(innerContext),
              onOpenRoute: (route) => _openRouteDetail(innerContext, route),
            ),
            AccessibilityScreen(
              colors: c,
              isEnglish: _isEnglish,
              highContrast: _highContrast,
              largeText: _largeText,
              autoVoice: _autoVoice,
              onHighContrastChanged: (v) => setState(() => _highContrast = v),
              onLargeTextChanged: (v) => setState(() => _largeText = v),
              onAutoVoiceChanged: (v) => setState(() => _autoVoice = v),
              onLanguageChanged: (en) => setState(() => _isEnglish = en),
            ),
          ];

          return Scaffold(
            backgroundColor: c.background,
            body: screens[_currentIndex],
            bottomNavigationBar: _AccessibleBottomNav(
              currentIndex: _currentIndex,
              colors: c,
              isEnglish: _isEnglish,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
          );
        },
      ),
    );
  }

  void _openRouteDetail(BuildContext context, BusRoute route) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteDetailScreen(
          route: route,
          colors: MayaColors(_highContrast),
          isEnglish: _isEnglish,
          onPlayVoice: () {
            final msg = _isEnglish
                ? 'Route ${route.code} to ${route.name}. Next bus in ${route.eta}. Fare ${route.fare}.'
                : 'Ruta ${route.code} hacia ${route.name}. Próximo camión en ${route.eta}. Tarifa ${route.fare}.';
            _announceVoice(context, msg);
          },
        ),
      ),
    );
  }

  void _openQrScannerModal(BuildContext context) {
    final c = MayaColors(_highContrast);
    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.qr_code_scanner, color: c.secondary, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _isEnglish ? 'Scan Smart Stop (QR / NFC)' : 'Escanear Parada Inteligente (QR / NFC)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: c.textPrimary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: c.primary,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.border, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.nfc, color: _highContrast ? c.secondary : Colors.white, size: 40),
                    const SizedBox(height: 8),
                    Text(
                      _isEnglish
                          ? 'Point camera at QR or tap NFC tag\n(Select a stop below to simulate)'
                          : 'Apunta al QR o acerca el celular al NFC\n(Selecciona una parada para simular)',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _highContrast ? Colors.white : Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...mockStops.map((stop) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: c.border, width: 1.5),
                        foregroundColor: c.textPrimary,
                        alignment: Alignment.centerLeft,
                      ),
                      icon: Icon(Icons.location_on, color: c.secondary),
                      label: Text('${stop.name} (${stop.id})'),
                      onPressed: () {
                        setState(() => _activeStop = stop);
                        Navigator.pop(sheetCtx);
                        if (_autoVoice) {
                          _announceVoice(
                            context,
                            _isEnglish
                                ? 'Connected to ${stop.name}. Next bus ${stop.nextBus.code} in ${stop.nextBus.eta}.'
                                : 'Conectado a ${stop.name}. Próximo camión ${stop.nextBus.code} en ${stop.nextBus.eta}.',
                          );
                        }
                      },
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// BARRA DE NAVEGACIÓN INFERIOR ACCESIBLE (INDICADOR + COLOR)
// ============================================================================
class _AccessibleBottomNav extends StatelessWidget {
  final int currentIndex;
  final MayaColors colors;
  final bool isEnglish;
  final ValueChanged<int> onTap;

  const _AccessibleBottomNav({
    required this.currentIndex,
    required this.colors,
    required this.isEnglish,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.map_outlined, Icons.map, isEnglish ? 'Home' : 'Inicio'),
      (Icons.directions_bus_outlined, Icons.directions_bus, isEnglish ? 'Routes' : 'Rutas'),
      (Icons.qr_code_scanner, Icons.qr_code_scanner, isEnglish ? 'QR Stop' : 'Parada QR'),
      (Icons.accessibility_new, Icons.accessibility_new, isEnglish ? 'Access.' : 'Accesib.'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.border, width: 1.5)),
      ),
      child: SafeArea(
        child: Row(
          children: List.generate(items.length, (i) {
            final active = i == currentIndex;
            final item = items[i];
            return Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: SizedBox(
                  height: 64, // > 48px área táctil WCAG
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Línea superior para no depender solo del color (daltonismo)
                      Container(
                        height: 3,
                        width: 40,
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color: active ? colors.secondary : Colors.transparent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                        decoration: BoxDecoration(
                          color: active ? colors.activePill : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          active ? item.$2 : item.$1,
                          color: active ? colors.secondary : colors.textSecondary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.$3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: active ? FontWeight.bold : FontWeight.w500,
                          color: active ? colors.secondary : colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ============================================================================
// PANTALLA 1: INICIO (FIEL A FIGMA + BOTÓN QR)
// ============================================================================
class HomeScreen extends StatefulWidget {
  final MayaColors colors;
  final bool isEnglish;
  final VoidCallback onToggleLanguage;
  final ValueChanged<BusRoute> onOpenRoute;
  final VoidCallback onGoToQr;

  const HomeScreen({
    super.key,
    required this.colors,
    required this.isEnglish,
    required this.onToggleLanguage,
    required this.onOpenRoute,
    required this.onGoToQr,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  bool _showSuggestions = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    final query = _searchCtrl.text.toLowerCase();
    final filtered = mockRoutes.where((r) =>
        r.name.toLowerCase().contains(query) ||
        r.code.toLowerCase().contains(query) ||
        r.description.toLowerCase().contains(query)).toList();

    return Column(
      children: [
        // Encabezado superior limpio (solo MAYABUS + ES | EN)
        Container(
          color: c.primary,
          padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'MAYABUS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(
                height: 36,
                child: OutlinedButton(
                  onPressed: widget.onToggleLanguage,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: c.highContrast ? c.secondary : const Color(0x26FFFFFF),
                    foregroundColor: c.highContrast ? Colors.black : Colors.white,
                    side: BorderSide(color: c.highContrast ? c.secondary : const Color(0x66FFFFFF)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                  child: Text(
                    widget.isEnglish ? 'EN | ES' : 'ES | EN',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Cuerpo principal sobre fondo claro
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            children: [
              // Buscador blanco con sombra suave (fuera del header azul)
              Container(
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: c.border, width: c.highContrast ? 2 : 1),
                  boxShadow: c.highContrast
                      ? []
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: TextField(
                  controller: _searchCtrl,
                  onTap: () => setState(() => _showSuggestions = true),
                  onChanged: (_) => setState(() => _showSuggestions = true),
                  style: TextStyle(color: c.textPrimary, fontSize: 15),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: c.secondary),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close, color: c.textSecondary),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _showSuggestions = false);
                            },
                          )
                        : null,
                    hintText: widget.isEnglish
                        ? 'Where to? e.g. Hotel Zone, UPQROO...'
                        : '¿A dónde vas? Ej. Zona Hotelera...',
                    hintStyle: TextStyle(color: c.textSecondary),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  ),
                ),
              ),

              // Autocompletado
              if (_showSuggestions) ...[
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: c.border, width: 1.5),
                  ),
                  child: Column(
                    children: filtered.map((r) {
                      return ListTile(
                        dense: true,
                        leading: Icon(Icons.place, color: c.secondary),
                        title: Text('${r.name} · ${r.code}',
                            style: TextStyle(color: c.textPrimary, fontWeight: FontWeight.w600)),
                        subtitle: Text(r.description, style: TextStyle(color: c.textSecondary)),
                        onTap: () {
                          setState(() => _showSuggestions = false);
                          widget.onOpenRoute(r);
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // Mapa estilizado de Cancún (fiel a Figma + botón Escanear QR)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 210,
                  decoration: BoxDecoration(
                    color: c.highContrast ? const Color(0xFF141414) : const Color(0xFFE3F2F5),
                    border: Border.all(color: c.border, width: c.highContrast ? 2 : 1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      // Calles y línea de ruta dibujadas
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _CancunMapPainter(highContrast: c.highContrast),
                        ),
                      ),
                      // Punto de ubicación actual del usuario
                      Positioned(
                        top: 92,
                        left: 140,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0284C7),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0284C7).withOpacity(0.35),
                                blurRadius: 10,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Pin Parada Av. Tulum
                      Positioned(
                        top: 22,
                        left: 16,
                        child: _MapPinChip(
                          label: 'Parada Av. Tulum',
                          colors: c,
                          onTap: widget.onGoToQr,
                        ),
                      ),
                      // Pin Crucero
                      Positioned(
                        top: 86,
                        right: 18,
                        child: _MapPinChip(
                          label: 'Crucero',
                          colors: c,
                          onTap: widget.onGoToQr,
                        ),
                      ),
                      // Etiqueta inferior + Botón naranja Escanear QR
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: c.surface.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: c.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.my_location, size: 14, color: c.secondary),
                                  const SizedBox(width: 6),
                                  Text(
                                    widget.isEnglish ? 'Cancún Live' : 'Cancún en vivo',
                                    style: TextStyle(
                                      color: c.textPrimary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 44,
                              child: ElevatedButton.icon(
                                onPressed: widget.onGoToQr,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: c.accent,
                                  foregroundColor: c.accentText,
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                ),
                                icon: const Icon(Icons.qr_code_scanner, size: 18),
                                label: Text(
                                  widget.isEnglish ? 'Scan QR' : 'Escanear QR',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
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

              const SizedBox(height: 20),

              // Título de sección
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.isEnglish ? 'Next buses nearby' : 'Próximos camiones cerca',
                    style: TextStyle(
                      color: c.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  Text(
                    widget.isEnglish ? 'Live' : 'En vivo',
                    style: TextStyle(
                      color: c.secondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Lista de próximos camiones
              ...mockRoutes.take(2).map((route) => _RouteCard(
                    route: route,
                    colors: c,
                    isEnglish: widget.isEnglish,
                    onTap: () => widget.onOpenRoute(route),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}

class _CancunMapPainter extends CustomPainter {
  final bool highContrast;
  const _CancunMapPainter({required this.highContrast});

  @override
  void paint(Canvas canvas, Size size) {
    // Calles secundarias
    final roadPaint = Paint()
      ..color = highContrast ? const Color(0xFF2B2B2B) : Colors.white
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.25), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.72), Offset(size.width, size.height * 0.65), roadPaint);
    canvas.drawLine(Offset(size.width * 0.28, 0), Offset(size.width * 0.35, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.72, 0), Offset(size.width * 0.65, size.height), roadPaint);

    // Línea principal de ruta (Av. Tulum -> Zona Hotelera)
    final routePaint = Paint()
      ..color = highContrast ? const Color(0xFFFFD60A) : const Color(0xFF007F91)
      ..strokeWidth = 4.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.18)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.48, size.width * 0.88, size.height * 0.42);

    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(covariant _CancunMapPainter oldDelegate) =>
      oldDelegate.highContrast != highContrast;
}

class _MapPinChip extends StatelessWidget {
  final String label;
  final MayaColors colors;
  final VoidCallback onTap;

  const _MapPinChip({required this.label, required this.colors, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colors.highContrast ? colors.secondary : Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.directions_bus, size: 14, color: colors.highContrast ? colors.secondary : Colors.white),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PANTALLA 2: RUTAS (TARJETAS DE RUTA + FILTROS)
// ============================================================================
class RoutesScreen extends StatefulWidget {
  final MayaColors colors;
  final bool isEnglish;
  final VoidCallback onToggleLanguage;
  final ValueChanged<BusRoute> onOpenRoute;

  const RoutesScreen({
    super.key,
    required this.colors,
    required this.isEnglish,
    required this.onToggleLanguage,
    required this.onOpenRoute,
  });

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  String _selectedFilter = 'Todas';

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    final filters = ['Todas', 'Zona Hotelera', 'Centro', 'Universidades'];
    final visibleRoutes = _selectedFilter == 'Todas'
        ? mockRoutes
        : mockRoutes.where((r) => r.category == _selectedFilter).toList();

    return Column(
      children: [
        Container(
          color: c.primary,
          padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.isEnglish ? 'Cancún Routes' : 'Rutas de Cancún',
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: widget.onToggleLanguage,
                style: TextButton.styleFrom(
                  backgroundColor: c.highContrast ? c.secondary : const Color(0x33FFFFFF),
                  foregroundColor: c.highContrast ? Colors.black : Colors.white,
                ),
                child: Text(widget.isEnglish ? 'EN | ES' : 'ES | EN', style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 60,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final f = filters[i];
              final selected = f == _selectedFilter;
              return ChoiceChip(
                label: Text(f),
                selected: selected,
                selectedColor: c.secondary,
                backgroundColor: c.surface,
                labelStyle: TextStyle(
                  color: selected ? (c.highContrast ? Colors.black : Colors.white) : c.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                side: BorderSide(color: c.border),
                onSelected: (_) => setState(() => _selectedFilter = f),
              );
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: visibleRoutes.length,
            itemBuilder: (_, i) => _RouteCard(
              route: visibleRoutes[i],
              colors: c,
              isEnglish: widget.isEnglish,
              onTap: () => widget.onOpenRoute(visibleRoutes[i]),
            ),
          ),
        ),
      ],
    );
  }
}

class _RouteCard extends StatelessWidget {
  final BusRoute route;
  final MayaColors colors;
  final bool isEnglish;
  final VoidCallback onTap;

  const _RouteCard({
    required this.route,
    required this.colors,
    required this.isEnglish,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: colors.surface,
      elevation: colors.highContrast ? 0 : 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.border, width: colors.highContrast ? 2 : 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.secondary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  route.code,
                  style: TextStyle(
                    color: colors.highContrast ? Colors.black : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(route.name, style: TextStyle(color: colors.textPrimary, fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(route.description, style: TextStyle(color: colors.textSecondary, fontSize: 14)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(route.fare, style: TextStyle(color: colors.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(width: 12),
                        if (route.accessible) ...[
                          Icon(Icons.accessible, size: 18, color: colors.secondary),
                          const SizedBox(width: 4),
                          Text(isEnglish ? 'Accessible' : 'Accesible', style: TextStyle(color: colors.secondary, fontSize: 13, fontWeight: FontWeight.w600)),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(route.eta, style: TextStyle(color: colors.accent, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Icon(Icons.chevron_right, color: colors.textSecondary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// PANTALLA 3: DETALLE DE RUTA (LÍNEA DE TIEMPO VERTICAL)
// ============================================================================
class RouteDetailScreen extends StatelessWidget {
  final BusRoute route;
  final MayaColors colors;
  final bool isEnglish;
  final VoidCallback onPlayVoice;

  const RouteDetailScreen({
    super.key,
    required this.route,
    required this.colors,
    required this.isEnglish,
    required this.onPlayVoice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: Colors.white,
        title: Text('${route.code} · ${route.name}', style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: isEnglish ? 'Voice announcement' : 'Anuncio por voz',
            icon: Icon(Icons.volume_up, color: colors.highContrast ? colors.secondary : Colors.white),
            onPressed: onPlayVoice,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Alerta de llegada
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.accent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(Icons.access_time_filled, color: colors.accentText, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isEnglish ? 'Next bus in ${route.eta}' : 'Próximo camión en ${route.eta}',
                        style: TextStyle(color: colors.accentText, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${route.fare} · ${route.accessible ? (isEnglish ? "Accessible unit" : "Unidad accesible") : ""}',
                        style: TextStyle(color: colors.accentText, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            isEnglish ? 'STOP-BY-STOP TIMELINE' : 'RECORRIDO Y PARADAS EN VIVO',
            style: TextStyle(color: colors.textSecondary, fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ...List.generate(route.stops.length, (i) {
            final stop = route.stops[i];
            final isLast = i == route.stops.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: stop.isCurrent
                            ? colors.accent
                            : (stop.isPassed ? colors.textSecondary : colors.secondary),
                      ),
                      child: Icon(
                        stop.isCurrent ? Icons.directions_bus : Icons.circle,
                        size: stop.isCurrent ? 14 : 8,
                        color: colors.highContrast ? Colors.black : Colors.white,
                      ),
                    ),
                    if (!isLast) Container(width: 3, height: 44, color: colors.border),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stop.name,
                          style: TextStyle(
                            color: colors.textPrimary,
                            fontSize: 16,
                            fontWeight: stop.isCurrent ? FontWeight.bold : FontWeight.w600,
                          ),
                        ),
                        Text(stop.timeLabel, style: TextStyle(color: stop.isCurrent ? colors.accent : colors.textSecondary)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 8),
          SizedBox(
            height: 56,
            child: ElevatedButton.icon(
              onPressed: onPlayVoice,
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: colors.accentText,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              icon: const Icon(Icons.volume_up, size: 24),
              label: Text(
                isEnglish ? 'Listen to route status' : 'Escuchar estado de la ruta',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PANTALLA 4: PARADA INTELIGENTE (QR / NFC + ESP32) + VISTA ALTO CONTRASTE
// ============================================================================
class SmartStopScreen extends StatelessWidget {
  final MayaColors colors;
  final bool isEnglish;
  final SmartStopData stop;
  final VoidCallback onPlayVoice;
  final VoidCallback onScanNewStop;
  final ValueChanged<BusRoute> onOpenRoute;

  const SmartStopScreen({
    super.key,
    required this.colors,
    required this.isEnglish,
    required this.stop,
    required this.onPlayVoice,
    required this.onScanNewStop,
    required this.onOpenRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          color: colors.primary,
          padding: const EdgeInsets.fromLTRB(16, 48, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.sensors, color: colors.highContrast ? colors.secondary : const Color(0xFF80DEEA), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    stop.espStatus,
                    style: TextStyle(
                      color: colors.highContrast ? colors.secondary : const Color(0xFFCCFBF1),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                stop.name,
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Tarjeta de próxima llegada destacada
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.secondary, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEnglish ? 'NEXT ARRIVAL' : 'PRÓXIMA LLEGADA',
                      style: TextStyle(color: colors.secondary, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '${stop.nextBus.code} ${stop.nextBus.name}',
                            style: TextStyle(color: colors.textPrimary, fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          stop.nextBus.eta,
                          style: TextStyle(color: colors.accent, fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isEnglish ? 'Accessible unit · Air conditioning' : 'Unidad accesible · Aire acondicionado',
                      style: TextStyle(color: colors.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Botón grande WCAG: Escuchar anuncio por voz
              SizedBox(
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: onPlayVoice,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: colors.accentText,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  icon: const Icon(Icons.volume_up, size: 28),
                  label: Text(
                    isEnglish ? 'Listen to voice announcement' : 'Escuchar anuncio por voz',
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Botón específico para escanear QR / NFC
              SizedBox(
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: onScanNewStop,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.textPrimary,
                    side: BorderSide(color: colors.border, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  icon: Icon(Icons.qr_code_scanner, color: colors.secondary),
                  label: Text(
                    isEnglish ? 'Scan another stop (QR / NFC)' : 'Escanear otra parada (QR / NFC)',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                isEnglish ? 'ROUTES AT THIS STOP' : 'RUTAS EN ESTA PARADA',
                style: TextStyle(color: colors.textSecondary, fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 12),
              ...stop.routes.map((r) => _RouteCard(
                    route: r,
                    colors: colors,
                    isEnglish: isEnglish,
                    onTap: () => onOpenRoute(r),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// PANTALLA 5: ACCESIBILIDAD Y AJUSTES
// ============================================================================
class AccessibilityScreen extends StatelessWidget {
  final MayaColors colors;
  final bool isEnglish;
  final bool highContrast;
  final bool largeText;
  final bool autoVoice;
  final ValueChanged<bool> onHighContrastChanged;
  final ValueChanged<bool> onLargeTextChanged;
  final ValueChanged<bool> onAutoVoiceChanged;
  final ValueChanged<bool> onLanguageChanged;

  const AccessibilityScreen({
    super.key,
    required this.colors,
    required this.isEnglish,
    required this.highContrast,
    required this.largeText,
    required this.autoVoice,
    required this.onHighContrastChanged,
    required this.onLargeTextChanged,
    required this.onAutoVoiceChanged,
    required this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          color: colors.primary,
          padding: const EdgeInsets.fromLTRB(16, 48, 16, 20),
          child: Text(
            isEnglish ? 'Accessibility & Settings' : 'Accesibilidad y Ajustes',
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SettingSwitchTile(
                colors: colors,
                icon: Icons.contrast,
                title: isEnglish ? 'High Contrast Mode' : 'Modo Alto Contraste',
                subtitle: isEnglish ? 'Black background & yellow accents (WCAG AAA)' : 'Fondo negro y acentos amarillos (WCAG AAA)',
                value: highContrast,
                onChanged: onHighContrastChanged,
              ),
              _SettingSwitchTile(
                colors: colors,
                icon: Icons.format_size,
                title: isEnglish ? 'Large Text (1.25x)' : 'Texto Grande (1.25x)',
                subtitle: isEnglish ? 'Increases readability for seniors' : 'Mejora la legibilidad para adultos mayores',
                value: largeText,
                onChanged: onLargeTextChanged,
              ),
              _SettingSwitchTile(
                colors: colors,
                icon: Icons.record_voice_over,
                title: isEnglish ? 'Auto Voice Announcements' : 'Anuncios de Voz Automáticos',
                subtitle: isEnglish ? 'Reads next bus when scanning QR/NFC' : 'Lee la próxima ruta al escanear QR/NFC',
                value: autoVoice,
                onChanged: onAutoVoiceChanged,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.border, width: colors.highContrast ? 2 : 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEnglish ? 'Language / Idioma' : 'Idioma / Language',
                      style: TextStyle(color: colors.textPrimary, fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () => onLanguageChanged(false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: !isEnglish ? colors.secondary : colors.background,
                                foregroundColor: !isEnglish ? (colors.highContrast ? Colors.black : Colors.white) : colors.textPrimary,
                                side: BorderSide(color: colors.border),
                              ),
                              child: const Text('Español', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () => onLanguageChanged(true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isEnglish ? colors.secondary : colors.background,
                                foregroundColor: isEnglish ? (colors.highContrast ? Colors.black : Colors.white) : colors.textPrimary,
                                side: BorderSide(color: colors.border),
                              ),
                              child: const Text('English', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingSwitchTile extends StatelessWidget {
  final MayaColors colors;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingSwitchTile({
    required this.colors,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border, width: colors.highContrast ? 2 : 1),
      ),
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        secondary: Icon(icon, color: colors.secondary, size: 28),
        title: Text(title, style: TextStyle(color: colors.textPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: TextStyle(color: colors.textSecondary, fontSize: 13)),
        activeThumbColor: colors.highContrast ? Colors.black : Colors.white,
        activeTrackColor: colors.secondary,
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}