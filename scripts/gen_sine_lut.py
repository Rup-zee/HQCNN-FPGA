import math

with open("sine_lut.hex", "w") as f:

    for i in range(256):

        angle = 2.0 * math.pi * i / 256.0

        value = int(round(127 * math.sin(angle)))

        if value < 0:
            value = (256 + value) & 0xFF

        f.write(f"{value:02x}\n")

print("Generated sine_lut.hex")
