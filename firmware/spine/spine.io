#include <Servo.h>

Servo neck;
const int LED_PIN = 13;

void setup() {
  pinMode(LED_PIN, OUTPUT);
  neck.attach(9);
  neck.write(90);
  Serial.begin(115200);
  Serial.println("READY");
}

void loop() {
  if (Serial.available()) {
    String line = Serial.readStringUntil('\n');
    line.trim();

    if (line.startsWith("SERVO ")) {
      int angle = constrain(line.substring(6).toInt(), 0, 180);
      neck.write(angle);
      Serial.print("OK SERVO ");
      Serial.println(angle);
    } else if (line.startsWith("LED ")) {
      int on = line.substring(4).toInt();
      digitalWrite(LED_PIN, on ? HIGH : LOW);
      Serial.print("OK LED ");
      Serial.println(on);
    } else if (line.length() > 0) {
      Serial.println("ERR unknown command");
    }
  }
}