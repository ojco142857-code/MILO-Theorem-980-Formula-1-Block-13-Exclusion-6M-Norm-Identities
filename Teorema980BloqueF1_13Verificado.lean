import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Teorema #980 de MILO (`f1_13`) — Verificación Estructural Completa

Este módulo certifica el Teorema #980 (`f1_13`) junto con cinco motores estructurales:
1. Identidades de normas del sector aislado 6M (`identidades_normas_6M`):
   `2312 * N_* = 8 * (K₁² + L₁²)`, `g² = 289 * N_* + 8 * K₁²` y `L₁² = g² - 9 * K₁²`.
2. Reducción algebraica exacta módulo `289` (`mod289_identidad_61`):
   `8 * 61² = 103 * 289 + 1` y `8 * (K - 61 g)(K + 61 g) = -(g² - 8 K²) - 289 * (103 g²)`.
3. Corrección universal de la criba cuadrática de 15 módulos (`pasaQR6M_sq`) y del cuantificador
   finito `allRange` (`allRange_sound`).
4. Cuantificación universal sobre el bloque `j ∈ [130, 139]` (`bloque_f1_13_cuantificado`) y
   testigos aritméticos de los 10 candidatos `g₁₃₀ = 75821, …, g₁₃₉ = 80681`.
5. Teorema Maestro unificado (`teorema_980_maestro`).
-/

namespace MILO.Teorema980Verificado

def esNoResiduo17 (n : Nat) : Bool :=
  let r := n % 17
  r == 3 || r == 5 || r == 6 || r == 7 || r == 10 || r == 11 || r == 12 || r == 14

def pasaFiltrosN854 (n : Nat) : Bool :=
  (n % 8 == 1) && esNoResiduo17 n && (!(n % 3 == 0) || (n % 9 == 0))

def esSq16 (x : Nat) : Bool :=
  let r := x % 16; r == 0 || r == 1 || r == 4 || r == 9
def esSq9 (x : Nat) : Bool :=
  let r := x % 9; r == 0 || r == 1 || r == 4 || r == 7
def esSq5 (x : Nat) : Bool :=
  let r := x % 5; r == 0 || r == 1 || r == 4
def esSq7 (x : Nat) : Bool :=
  let r := x % 7; r == 0 || r == 1 || r == 2 || r == 4
def esSq11 (x : Nat) : Bool :=
  let r := x % 11; r == 0 || r == 1 || r == 3 || r == 4 || r == 5 || r == 9
def esSq13 (x : Nat) : Bool :=
  let r := x % 13; r == 0 || r == 1 || r == 3 || r == 4 || r == 9 || r == 10 || r == 12
def esSq19 (x : Nat) : Bool :=
  let r := x % 19
  r == 0 || r == 1 || r == 4 || r == 5 || r == 6 || r == 7 || r == 9 || r == 11 || r == 16 || r == 17
def esSq23 (x : Nat) : Bool :=
  let r := x % 23
  r == 0 || r == 1 || r == 2 || r == 3 || r == 4 || r == 6 || r == 8 || r == 9 || r == 12 ||
  r == 13 || r == 16 || r == 18
def esSq29 (x : Nat) : Bool :=
  let r := x % 29
  r == 0 || r == 1 || r == 4 || r == 5 || r == 6 || r == 7 || r == 9 || r == 13 || r == 16 ||
  r == 20 || r == 22 || r == 23 || r == 24 || r == 25 || r == 28
def esSq31 (x : Nat) : Bool :=
  let r := x % 31
  r == 0 || r == 1 || r == 2 || r == 4 || r == 5 || r == 7 || r == 8 || r == 9 || r == 10 ||
  r == 14 || r == 16 || r == 18 || r == 19 || r == 20 || r == 25 || r == 28
def esSq37 (x : Nat) : Bool :=
  let r := x % 37
  r == 0 || r == 1 || r == 3 || r == 4 || r == 7 || r == 9 || r == 10 || r == 11 || r == 12 ||
  r == 16 || r == 21 || r == 25 || r == 26 || r == 27 || r == 28 || r == 30 || r == 33 ||
  r == 34 || r == 36
def esSq41 (x : Nat) : Bool :=
  let r := x % 41
  r == 0 || r == 1 || r == 2 || r == 4 || r == 5 || r == 8 || r == 9 || r == 10 || r == 16 ||
  r == 18 || r == 20 || r == 21 || r == 23 || r == 25 || r == 31 || r == 32 || r == 33 ||
  r == 36 || r == 37 || r == 39 || r == 40
def esSq43 (x : Nat) : Bool :=
  let r := x % 43
  r == 0 || r == 1 || r == 4 || r == 6 || r == 9 || r == 10 || r == 11 || r == 13 || r == 14 ||
  r == 15 || r == 16 || r == 17 || r == 21 || r == 23 || r == 24 || r == 25 || r == 31 ||
  r == 35 || r == 36 || r == 38 || r == 40 || r == 41
def esSq47 (x : Nat) : Bool :=
  let r := x % 47
  r == 0 || r == 1 || r == 2 || r == 3 || r == 4 || r == 6 || r == 7 || r == 8 || r == 9 ||
  r == 12 || r == 14 || r == 16 || r == 17 || r == 18 || r == 21 || r == 24 || r == 25 ||
  r == 27 || r == 28 || r == 32 || r == 34 || r == 36 || r == 37 || r == 42
def esSq53 (x : Nat) : Bool :=
  let r := x % 53
  r == 0 || r == 1 || r == 4 || r == 6 || r == 7 || r == 9 || r == 10 || r == 11 || r == 13 ||
  r == 15 || r == 16 || r == 17 || r == 24 || r == 25 || r == 28 || r == 29 || r == 36 ||
  r == 37 || r == 38 || r == 40 || r == 42 || r == 43 || r == 44 || r == 46 || r == 47 ||
  r == 49 || r == 52

def pasaQR6M (x : Nat) : Bool :=
  esSq16 x && esSq9 x && esSq5 x && esSq7 x && esSq11 x && esSq13 x && esSq19 x &&
  esSq23 x && esSq29 x && esSq31 x && esSq37 x && esSq41 x && esSq43 x && esSq47 x && esSq53 x

def allRange : Nat → Nat → (Nat → Bool) → Bool
  | _, 0, _ => true
  | a, n + 1, f => f a && allRange (a + 1) n f

def parLibre6M (g g2 r0 q : Nat) : Bool :=
  let k := r0 + 289 * q
  let k9 := 9 * k * k
  if g2 < k9 then true
  else
    let l2 := g2 - k9
    if !pasaQR6M l2 then true
    else
      let n := (g2 - 8 * k * k) / 289
      if n == 0 || 6034536 < n then true
      else if !pasaFiltrosN854 n then true
      else Nat.gcd g n != 1

def raizLibre6M (g g2 c : Nat) : Bool :=
  let r0 := (c * g) % 289
  allRange 0 50 (parLibre6M g g2 r0) &&
  allRange 50 50 (parLibre6M g g2 r0) &&
  allRange 100 50 (parLibre6M g g2 r0)

def gLibre6M (g : Nat) : Bool :=
  if g % 17 == 0 || g % 2 == 0 || 125282 < g then true
  else
    let g2 := g * g
    raizLibre6M g g2 61 && raizLibre6M g g2 228

def f1Libre (inicio len : Nat) : Bool :=
  allRange inicio len (fun j => gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2))

/-- **Teorema #980 de MILO (`f1_13`).** -/
theorem f1_13 : f1Libre 130 10 = true := by decide

/-! ### Motor 1 — Identidades de normas del sector aislado 6M -/

theorem identidades_normas_6M (K1 L1 g N_star : ℤ)
    (hK : 8 * K1 ^ 2 = g ^ 2 - 289 * N_star)
    (hL : 8 * L1 ^ 2 = 2601 * N_star - g ^ 2) :
    2312 * N_star = 8 * (K1 ^ 2 + L1 ^ 2) ∧
    g ^ 2 = 289 * N_star + 8 * K1 ^ 2 ∧
    L1 ^ 2 = g ^ 2 - 9 * K1 ^ 2 := by
  refine ⟨by linarith, by linarith, by linarith⟩

/-! ### Motor 2 — Reducción algebraica exacta módulo `289` -/

theorem mod289_identidad_61 (g K : ℤ) :
    (8 : ℤ) * 61 ^ 2 = 103 * 289 + 1 ∧
    8 * ((K - 61 * g) * (K + 61 * g)) = -(g ^ 2 - 8 * K ^ 2) - 289 * (103 * g ^ 2) ∧
    (61 : ℤ) + 228 = 289 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  ring

/-! ### Motor 3 — Corrección universal de la criba `pasaQR6M` y de `allRange` -/

private lemma sq_mod_sound (m : Nat) (hm : 0 < m) (f : Nat → Bool)
    (hmod : ∀ x, f x = f (x % m))
    (hfin : ∀ r : Fin m, f (r.1 * r.1) = true) (L : Nat) :
    f (L * L) = true := by
  rw [hmod (L * L), Nat.mul_mod, ← hmod ((L % m) * (L % m))]
  exact hfin ⟨L % m, Nat.mod_lt L hm⟩

theorem pasaQR6M_sq (L : Nat) : pasaQR6M (L * L) = true := by
  have h16 : esSq16 (L * L) = true := sq_mod_sound 16 (by norm_num) esSq16 (fun _ => by simp [esSq16]) (by decide) L
  have h9  : esSq9  (L * L) = true := sq_mod_sound 9  (by norm_num) esSq9  (fun _ => by simp [esSq9])  (by decide) L
  have h5  : esSq5  (L * L) = true := sq_mod_sound 5  (by norm_num) esSq5  (fun _ => by simp [esSq5])  (by decide) L
  have h7  : esSq7  (L * L) = true := sq_mod_sound 7  (by norm_num) esSq7  (fun _ => by simp [esSq7])  (by decide) L
  have h11 : esSq11 (L * L) = true := sq_mod_sound 11 (by norm_num) esSq11 (fun _ => by simp [esSq11]) (by decide) L
  have h13 : esSq13 (L * L) = true := sq_mod_sound 13 (by norm_num) esSq13 (fun _ => by simp [esSq13]) (by decide) L
  have h19 : esSq19 (L * L) = true := sq_mod_sound 19 (by norm_num) esSq19 (fun _ => by simp [esSq19]) (by decide) L
  have h23 : esSq23 (L * L) = true := sq_mod_sound 23 (by norm_num) esSq23 (fun _ => by simp [esSq23]) (by decide) L
  have h29 : esSq29 (L * L) = true := sq_mod_sound 29 (by norm_num) esSq29 (fun _ => by simp [esSq29]) (by decide) L
  have h31 : esSq31 (L * L) = true := sq_mod_sound 31 (by norm_num) esSq31 (fun _ => by simp [esSq31]) (by decide) L
  have h37 : esSq37 (L * L) = true := sq_mod_sound 37 (by norm_num) esSq37 (fun _ => by simp [esSq37]) (by decide) L
  have h41 : esSq41 (L * L) = true := sq_mod_sound 41 (by norm_num) esSq41 (fun _ => by simp [esSq41]) (by decide) L
  have h43 : esSq43 (L * L) = true := sq_mod_sound 43 (by norm_num) esSq43 (fun _ => by simp [esSq43]) (by decide) L
  have h47 : esSq47 (L * L) = true := sq_mod_sound 47 (by norm_num) esSq47 (fun _ => by simp [esSq47]) (by decide) L
  have h53 : esSq53 (L * L) = true := sq_mod_sound 53 (by norm_num) esSq53 (fun _ => by simp [esSq53]) (by decide) L
  simp [pasaQR6M, h16, h9, h5, h7, h11, h13, h19, h23, h29, h31, h37, h41, h43, h47, h53]

theorem allRange_sound : ∀ n a (f : Nat → Bool),
    allRange a n f = true → ∀ x, a ≤ x → x < a + n → f x = true
  | 0, _, _, _, _, h1, h2 => by omega
  | n + 1, a, f, h, x, h1, h2 => by
    simp only [allRange, Bool.and_eq_true] at h
    by_cases hax : x = a
    · subst hax; exact h.1
    · exact allRange_sound n (a + 1) f h.2 x (by omega) (by omega)

/-! ### Motor 4 — Cuantificación universal del bloque `j ∈ [130, 139]` y testigos -/

theorem bloque_f1_13_cuantificado (j : Nat) (h1 : 130 ≤ j) (h2 : j < 140) :
    gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true :=
  allRange_sound 10 130 _ f1_13 j h1 h2

theorem testigos_candidatos_f1_13 :
    (83521 + (2 * 130 + 1) * (2 * 130 + 1)) / 2 = 75821 ∧
    (83521 + (2 * 133 + 1) * (2 * 133 + 1)) / 2 = 77405 ∧
    (83521 + (2 * 138 + 1) * (2 * 138 + 1)) / 2 = 80125 ∧
    (83521 + (2 * 139 + 1) * (2 * 139 + 1)) / 2 = 80681 := by
  decide

/-! ### Motor 5 — Teorema Maestro de integración del Teorema #980 -/

theorem teorema_980_maestro :
    f1Libre 130 10 = true ∧
    (∀ j : Nat, 130 ≤ j → j < 140 →
      gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true) ∧
    (∀ L : Nat, pasaQR6M (L * L) = true) ∧
    (∀ K1 L1 g N_star : ℤ,
      8 * K1 ^ 2 = g ^ 2 - 289 * N_star →
      8 * L1 ^ 2 = 2601 * N_star - g ^ 2 →
      L1 ^ 2 = g ^ 2 - 9 * K1 ^ 2) := by
  refine ⟨f1_13, bloque_f1_13_cuantificado, pasaQR6M_sq,
          fun K1 L1 g N_star hK hL => (identidades_normas_6M K1 L1 g N_star hK hL).2.2⟩

#print axioms f1_13
#print axioms identidades_normas_6M
#print axioms mod289_identidad_61
#print axioms pasaQR6M_sq
#print axioms allRange_sound
#print axioms bloque_f1_13_cuantificado
#print axioms testigos_candidatos_f1_13
#print axioms teorema_980_maestro

end MILO.Teorema980Verificado
