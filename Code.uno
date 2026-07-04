// Sound-Activated Relay Trigger (One-Time Only)
// ACTIVE LOW Relay Module
// Sound Sensor (KY-038) OUT pin -> Arduino Pin 2
// Relay Module IN pin -> Arduino Pin 7

const int soundSensorPin = 2;   // Digital output from sound sensor
const int relayPin = 7;         // Relay module input pin

bool hasTriggered = false;      // Flag to ensure relay fires only ONCE

void setup() {
  // IMPORTANT: Set relay OFF (HIGH) BEFORE setting pinMode as OUTPUT
  // This avoids relay glitch/trigger during power-up
  digitalWrite(relayPin, HIGH);   // HIGH = OFF for Active LOW relay
  pinMode(relayPin, OUTPUT);
  digitalWrite(relayPin, HIGH);   // Confirm OFF again

  pinMode(soundSensorPin, INPUT);

  Serial.begin(9600);
  Serial.println("System ready. Relay OFF. Waiting for clap...");
}

void loop() {
  if (!hasTriggered) {
    int soundState = digitalRead(soundSensorPin);

    if (soundState == HIGH) {   // Loud sound detected
      Serial.println("Clap detected! Triggering relay...");

      digitalWrite(relayPin, LOW);   // LOW = ON for Active LOW relay
      delay(1000);                    // Keep ON for 1 second
      digitalWrite(relayPin, HIGH);   // LOW se HIGH = OFF

      hasTriggered = true;    // Lock — ab dobara clap se kuch nahi hoga
      Serial.println("Relay triggered once. Locked until reset.");
    }
  }
}
