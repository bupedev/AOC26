P ← ⊜⋕⊸≠@\n ▽⊸≠@\r       # Parsing function - remove \r, split on \n, parse
I ← P &fras "puzzle.txt" # Read file as string and parse
D ← ◴I                   # Distinct values from input
C ← ≡(/+=I) D            # Counts of each distinct value in the input
/×↙3⊏⍖C D                # Part 1 - The product of the three most common numbers
/×↙3⊏⍏C D                # Part 2 - The product of the three least common numbers