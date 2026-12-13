#include <Arduino.h>

float current = 90.0;
byte target = 90;
unsigned long lastTime = 0;
const unsigned long INTERVAL = 15; // Update servo every 15ms
byte pinRPWM = 5;
byte pinLPWM = 6;

volatile long count = 0;

void increaseCount() {
  byte readPin = digitalRead(3);

  if (readPin == LOW) {
    count += 1;
  } else {
    count -= 1;
  }
  
}

void setup() {
  pinMode(2, INPUT_PULLUP);
  pinMode(3, INPUT_PULLUP);
  Serial.begin(115200);
  Serial.println("READY");

  attachInterrupt(digitalPinToInterrupt(2), increaseCount, RISING);
}

void loop() {

    Serial.print(digitalRead(2));
    Serial.print(" ");
    Serial.println(digitalRead(3));
    delay(50);

    Serial.println(count);
  
}