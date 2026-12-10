import serial
import time

with serial.Serial("/dev/ttyACM0", 115200, timeout=2) as port:
    time.sleep(2)  # the Arduino resets when the port opens
    print(port.readline().decode().strip())  # expect READY

    for cmd in ["LED 1", "SERVO 0", "SERVO 180", "SERVO 90", "LED 0"]:
        port.write((cmd + "\n").encode())
        print(port.readline().decode().strip())
        time.sleep(1)