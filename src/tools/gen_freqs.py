# generate game boy note frequency lookup table

import io

detune_cents = -37.6
rows = 8
columns = 12

with io.open("freqs.txt", "w") as f:
    for i in range(rows):
        f.write("\ndw")
        for j in range(columns):
            a = int(2048 - 131072 / round(440 * 2 ** ((-33 + detune_cents / 100 + columns * i + j) / 12)))
            f.write(f" 0x{a%256:02x}{int(a/256):02x},")
            
