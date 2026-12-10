import Mathlib

private def rule84ModThreeStep (a b c : ZMod 3) : ZMod 3 :=
  (a + b + a * b) * (1 + c)

def rule84ModThreeOrbit : ℕ → ℤ → ZMod 3
  | 0, x => if x = 0 then 1 else 0
  | t + 1, x => rule84ModThreeStep (rule84ModThreeOrbit t (x - 1))
      (rule84ModThreeOrbit t x) (rule84ModThreeOrbit t (x + 1))

def wishpool_target_prop : Prop :=
  rule84ModThreeOrbit 0 0 = 1 ∧ ∀ s : ℕ,
    rule84ModThreeOrbit (3 * s + 1) 0 = 1 ∧
      rule84ModThreeOrbit (3 * s + 2) 0 = 2 ∧
      rule84ModThreeOrbit (3 * s + 3) 0 = 2
