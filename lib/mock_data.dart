// Modelos y datos de ejemplo para transporte público urbano de Cancún
// Modificable rápidamente durante el cambio en vivo de la defensa.

class RutaTransporte {
  final String codigo;
  final String nombre;
  final String destino;
  final int minutosLlegada;
  final double tarifaMxn;
  final bool esAccesible; // Rampa / unidad moderna
  final List<String> paradas;

  const RutaTransporte({
    required this.codigo,
    required this.nombre,
    required this.destino,
    required this.minutosLlegada,
    required this.tarifaMxn,
    required this.esAccesible,
    required this.paradas,
  });
}

class ParadaUrbana {
  final String id;
  final String nombre;
  final String referencia;
  final String distancia;
  final List<String> codigosRuta;

  const ParadaUrbana({
    required this.id,
    required this.nombre,
    required this.referencia,
    required this.distancia,
    required this.codigosRuta,
  });
}

// --- DATOS DE EJEMPLO (CANCÚN) ---
const List<RutaTransporte> kRutasCancun = [
  RutaTransporte(
    codigo: 'R-1',
    nombre: 'Zona Hotelera',
    destino: 'Blvd. Kukulcán / Playa Delfines',
    minutosLlegada: 4,
    tarifaMxn: 12.0,
    esAccesible: true,
    paradas: ['Crucero', 'Av. Tulum (Palacio)', 'Plaza Caracol', 'Playa Delfines'],
  ),
  RutaTransporte(
    codigo: 'R-2',
    nombre: 'Plaza Las Américas',
    destino: 'Av. Tulum / Zona Hotelera',
    minutosLlegada: 7,
    tarifaMxn: 12.0,
    esAccesible: true,
    paradas: ['Av. Kabah', 'Plaza Las Américas', 'Av. Tulum (Palacio)', 'Km 0'],
  ),
  RutaTransporte(
    codigo: 'R-15',
    nombre: 'UPQROO / Nichupté',
    destino: 'Universidad Politécnica Q. Roo',
    minutosLlegada: 12,
    tarifaMxn: 10.0,
    esAccesible: false,
    paradas: ['Crucero', 'Av. López Portillo', 'Av. Nichupté', 'Campus UPQROO'],
  ),
  RutaTransporte(
    codigo: 'R-27',
    nombre: 'Puerto Juárez',
    destino: 'Terminal Marítima Ferry',
    minutosLlegada: 9,
    tarifaMxn: 10.0,
    esAccesible: false,
    paradas: ['Av. Tulum (Palacio)', 'Crucero', 'Av. José López Portillo', 'Puerto Juárez'],
  ),
];

const List<ParadaUrbana> kParadasCancun = [
  ParadaUrbana(
    id: 'P-01',
    nombre: 'Parada Av. Tulum',
    referencia: 'Frente a Palacio Municipal',
    distancia: '120 m',
    codigosRuta: ['R-1', 'R-2', 'R-27'],
  ),
  ParadaUrbana(
    id: 'P-02',
    nombre: 'Parada El Crucero',
    referencia: 'Av. Tulum esq. López Portillo',
    distancia: '350 m',
    codigosRuta: ['R-1', 'R-15', 'R-27'],
  ),
  ParadaUrbana(
    id: 'P-03',
    nombre: 'Parada Plaza Las Américas',
    referencia: 'Acceso principal Av. Tulum',
    distancia: '600 m',
    codigosRuta: ['R-2'],
  ),
];