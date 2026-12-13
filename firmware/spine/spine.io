#include <Servo.h>

Servo neck;
const int LED_PIN = 13;
float current = 90.0;
byte target = 90;
unsigned long lastTime = 0;
const unsigned long INTERVAL = 15; // Update servo every 15ms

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
          Serial.println("ERR angle too large");
        } else if (angleInt < 20) {
          Serial.println("ERR angle too small");
        } else {
          target = angleInt;
          Serial.print("OK PAN ");
          Serial.println(target);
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

  // Run servo smoothing at a fixed interval
  unsigned long now = millis();
  if (now - lastTime >= INTERVAL) {
    lastTime = now; // Reset the timer

    // Only move if we haven't reached the target yet
    if (abs(target - current) > 0.05) {
      current += (target - current) * 0.1;
      neck.write(round(current)); // round() gives cleaner integer steps for Servo.write()
    } else {
      current = target; // Snap to exact target at the very end
    }
  }
}