#include <Wire.h>
#include <LiquidCrystal_I2C.h>

LiquidCrystal_I2C lcd(0x27, 16, 2);

const int BTN_PIN = 15;
const int BUZZER_PIN = 4;

int rutaActual = 0;
String rutas[] = {"R-2 Zona Hotelera.", "R-17 Prado Norte", "R-44 Tierra Maya"};
int tiempos[] = {4, 8, 2};
unsigned long ultimoCambio = 0;

void setup() {
  Serial.begin(115200);
  pinMode(BTN_PIN, INPUT_PULLUP);
  pinMode(BUZZER_PIN, OUTPUT);

  lcd.init();
  lcd.backlight();
  mostrarRuta();
}

void mostrarRuta() {
  lcd.clear();
  lcd.setCursor(0, 0);
  lcd.print(rutas[rutaActual]);
  lcd.setCursor(0, 1);
  lcd.print("Llega en ");
  lcd.print(tiempos[rutaActual]);
  lcd.print(" min");
}

void anunciarPorVoz() {
  lcd.clear();
  lcd.setCursor(0, 0);
  lcd.print("AUDIO ACTIVADO:");
  lcd.setCursor(0, 1);
  lcd.print(rutas[rutaActual]);

  // Pitido de confirmacion accesible
  tone(BUZZER_PIN, 1000, 200);
  delay(250);
  tone(BUZZER_PIN, 1500, 250);

  // Simulacion de salida de voz en el Monitor Serial
  Serial.println("========================================");
  Serial.print("[VOZ PARADA INTELIGENTE]: Proxima unidad ");
  Serial.print(rutas[rutaActual]);
  Serial.print(", llegando en ");
  Serial.print(tiempos[rutaActual]);
  Serial.println(" minutos.");
  Serial.println("========================================");

  delay(2500);
  mostrarRuta();
}

void loop() {
  // Si el usuario presiona el boton azul de accesibilidad
  if (digitalRead(BTN_PIN) == LOW) {
    anunciarPorVoz();
    delay(300);
  }

  // Rotar automaticamente las rutas en pantalla cada 4 segundos
  if (millis() - ultimoCambio > 4000) {
    ultimoCambio = millis();
    rutaActual = (rutaActual + 1) % 3;
    mostrarRuta();
  }
}