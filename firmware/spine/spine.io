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

bool isValidNumber(String s) {
  s.trim();
  if (s.length() == 0) return false;

  int start = (s.charAt(0) == '-' || s.charAt(0) == '+') ? 1 : 0;
  if (start == 1 && s.length() == 1) return false; // reject lone "-" or "+"

  for (unsigned int i = start; i < s.length(); i++) {
    if (!isDigit(s.charAt(i))) return false;
  }
  return true;
}


void loop() {
  if (Serial.available()) {
    String line = Serial.readStringUntil('\n');
    line.trim();

    if (line.startsWith("PAN ")) {
      int spaceIndex = line.indexOf(" ");
      String angleString = line.substring(spaceIndex + 1);

      if (!isValidNumber(angleString)) {
        Serial.println("ERR invalid angle");
      } else {
          int angleInt = angleString.toInt();

          if (angleInt > 160) {
            Serial.println("Angle is too large");
          } else if (angleInt < 20) {
            Serial.println("Angle is too small");
          } else {
            int angle = constrain(angleInt, 20, 160);
            neck.write(angle);
            Serial.print("OK PAN ");
            Serial.println(angle);
          }
        
      }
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