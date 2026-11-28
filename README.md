# MAYABUS — Movilidad Inteligente para Cancún

Aplicación móvil centrada en el usuario y vinculada a un prototipo de parada inteligente (ESP32) para consultar rutas, tarifas y tiempos estimados de llegada del transporte público en Cancún, Quintana Roo.

**Asignatura:** Diseño de Interfaces  
**Autor:** Rossbell Ricardo Pérez Tijerina (Matrícula: 202300172)

---

## Características Principales
- **5 pantallas funcionales en Flutter:** Inicio, Rutas, Detalle de Ruta, Escáner QR y Ajustes.
- **Accesibilidad WCAG 2.2 AA:** Retícula de 8pt, áreas táctiles amplias y **Modo Alto Contraste** (`#000000` / `#FFFFFF` / `#FFD60A`) para legibilidad bajo luz solar directa.
- **Soporte Bilingüe (`ES | EN`):** Cambio instantáneo de idioma para usuarios locales y turistas.
- **Integración con Parada Inteligente:** Escaneo de código QR simulado vinculado al prototipo de parada en **Wokwi (ESP32)**.
- **Validación Real:** Diseñado con base en encuesta a usuarios ($n = 8$) y validado mediante pruebas de usabilidad ($n = 5$) con una tasa de éxito global del **93.33%**.

---

## Enlaces del Proyecto
- **Prototipo en Figma (Lo-Fi, Hi-Fi y Navegable):** `https://www.figma.com/design/NB2YXwJDln85svlKQ1o58O/Global-%7C-Dise%C3%B1o-de-Interfaces?node-id=0-1&t=7cih0BEDGxHLpcea-1`
---

## Estructura del Repositorio
```text
├── lib/
│   └── main.dart          # Código fuente principal de MAYABUS (Flutter)
├── wokwi/                 # Código y circuito de la parada inteligente (ESP32)
├── pubspec.yaml           # Dependencias de Flutter
└── README.md              # Documentación del repositorio