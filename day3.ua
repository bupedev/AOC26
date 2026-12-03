P ← ⊜∘⊸≠@\n ▽⊸≠@\r        # Parsing function - remove \r, split on \n, parse
F ← P &fras "puzzle.txt"  # Puzzle input
I ← ⊚=@# F                # Indices for all trees
P ← ⧅<2I                  # All pairs of indices for all trees
V ← ≡(/-)P                # Displacement vectors between all pairs of indices
R ← ×1_¯1 ⇌               # Rotate a vector 90 deg CW
D ← ≡⍥R ⇡4 ¤              # Get displacement vectors for each edge
C ← |2 ↘1 \+ ⊂            # Convert single corner and displacement vector edges into square corners
X ← ≡(˜C D/-⟜(⊡0))        # Find all candidate squares
Z ← /+≡(/×(∊ I))          # Count the candidate squares where all of the corners are trees
Z X ⊏⊚≡(×⊓(>0)(=0)°⊟) V P # Part 1 - Only consider square edge candidates that are purely horizontal
Z X ⊏⊚≡(×⊓(≥0)(>0)°⊟) V P # Part 2 - Only consider square edge candidates with angle [0, pi/2)
