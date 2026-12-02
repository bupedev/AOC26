C ← "roygbv"           # Repeating pattern
I ← &fras "puzzle.txt" # Puzzle input
D ← ⨬(∘|+⧻C)⊸≤0-∩(⊗C)  # Measure distance between two colours
S ← /+≡(D°⊟♭)          # Sum distances between pairs of colours
P ← ⧈∘2 ⊂↙1C           # Arrange colours into pairs representing movements
S P I                  # Part 1 - Sum distances between colours
S P ⊏⍏⊸(⊗⇌↻1C)I        # Part 2 - Sum distances between sorted colours
