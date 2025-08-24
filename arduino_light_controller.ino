/*
 * Bluetooth Light Controller Arduino Sketch
 * Controls a relay module via Bluetooth commands from Flutter app
 * 
 * Hardware Setup:
 * - HC-05/HC-06 Bluetooth Module
 * - 5V Single Channel Relay Module
 * - Arduino Uno/Nano/ESP32
 * - AC Lamp/Bulb (connected through relay)
 * 
 * Wiring:
 * HC-05/HC-06:
 *   VCC -> Arduino 5V
 *   GND -> Arduino GND
 *   TX  -> Arduino Pin 2 (SoftwareSerial)
 *   RX  -> Arduino Pin 3 (SoftwareSerial)
 * 
 * Relay Module:
 *   VCC -> Arduino 5V
 *   GND -> Arduino GND
 *   Signal -> Arduino Pin 7
 * 
 * AC Load (Lamp):
 *   Live wire through relay COM and NO terminals
 *   Neutral wire direct connection
 *   Ground connection as per local electrical codes
 */

#include <SoftwareSerial.h>

// Pin definitions
#define RELAY_PIN 7
#define STATUS_LED_PIN 13  // Built-in LED for status indication

// Bluetooth module setup
SoftwareSerial bluetooth(2, 3); // RX, TX

// Variables
bool lightState = false;  // false = OFF, true = ON
unsigned long lastCommandTime = 0;
const unsigned long DEBOUNCE_TIME = 100; // 100ms debounce

void setup() {
  // Initialize serial communication for debugging
  Serial.begin(9600);
  Serial.println("Bluetooth Light Controller Starting...");
  
  // Initialize Bluetooth communication
  bluetooth.begin(9600);
  
  // Initialize pins
  pinMode(RELAY_PIN, OUTPUT);
  pinMode(STATUS_LED_PIN, OUTPUT);
  
  // Set initial state (light OFF)
  digitalWrite(RELAY_PIN, LOW);
  digitalWrite(STATUS_LED_PIN, LOW);
  lightState = false;
  
  // Send startup message
  bluetooth.println("Light Controller Ready");
  Serial.println("Light Controller Ready");
  Serial.println("Commands: '1' = ON, '0' = OFF");
}

void loop() {
  // Check for incoming Bluetooth commands
  if (bluetooth.available()) {
    char command = bluetooth.read();
    unsigned long currentTime = millis();
    
    // Debounce check
    if (currentTime - lastCommandTime > DEBOUNCE_TIME) {
      processCommand(command);
      lastCommandTime = currentTime;
    }
  }
  
  // Optional: Add heartbeat or status check
  static unsigned long lastHeartbeat = 0;
  if (millis() - lastHeartbeat > 30000) { // Every 30 seconds
    sendStatus();
    lastHeartbeat = millis();
  }
}

void processCommand(char command) {
  Serial.print("Received command: ");
  Serial.println(command);
  
  switch (command) {
    case '1':
      turnLightOn();
      break;
    case '0':
      turnLightOff();
      break;
    case 's': // Status request
      sendStatus();
      break;
    default:
      Serial.println("Invalid command received");
      bluetooth.println("Invalid command");
      break;
  }
}

void turnLightOn() {
  if (!lightState) {
    digitalWrite(RELAY_PIN, HIGH);
    digitalWrite(STATUS_LED_PIN, HIGH);
    lightState = true;
    
    Serial.println("Light turned ON");
    bluetooth.println("Light ON");
    
    // Send confirmation
    bluetooth.println("OK");
  } else {
    Serial.println("Light is already ON");
    bluetooth.println("Light already ON");
  }
}

void turnLightOff() {
  if (lightState) {
    digitalWrite(RELAY_PIN, LOW);
    digitalWrite(STATUS_LED_PIN, LOW);
    lightState = false;
    
    Serial.println("Light turned OFF");
    bluetooth.println("Light OFF");
    
    // Send confirmation
    bluetooth.println("OK");
  } else {
    Serial.println("Light is already OFF");
    bluetooth.println("Light already OFF");
  }
}

void sendStatus() {
  String status = lightState ? "Status: ON" : "Status: OFF";
  bluetooth.println(status);
  Serial.println(status);
}

// Safety function - emergency shutdown
void emergencyShutdown() {
  digitalWrite(RELAY_PIN, LOW);
  digitalWrite(STATUS_LED_PIN, LOW);
  lightState = false;
  bluetooth.println("EMERGENCY SHUTDOWN");
  Serial.println("EMERGENCY SHUTDOWN");
}

/*
 * Additional Safety Features:
 * 
 * 1. Watchdog Timer (if available on your Arduino):
 *    #include <avr/wdt.h>
 *    wdt_enable(WDTO_8S);
 *    wdt_reset(); // Reset watchdog in main loop
 * 
 * 2. Overcurrent Protection (if using current sensor):
 *    if (currentReading > MAX_CURRENT) {
 *      emergencyShutdown();
 *    }
 * 
 * 3. Temperature Monitoring (if using temperature sensor):
 *    if (temperature > MAX_TEMP) {
 *      emergencyShutdown();
 *    }
 * 
 * 4. Connection Timeout:
 *    if (millis() - lastCommandTime > CONNECTION_TIMEOUT) {
 *      emergencyShutdown();
 *    }
 */
