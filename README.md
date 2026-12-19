# Teorema #980 de MILO — Exclusión Formal del Bloque 13 de Fórmula 1 (`f1_13`) en la Franja Aislada $N_* \le 6\,034\,536$

**Autor / Author:** Guillermo Antonio Rojas Avilés — MILO, Honda, Tolima, Colombia (`https://cuadradosmagicos3x3.com/`)  
**Fecha / Date:** 18 de diciembre de 2026  
**Fuente en MILO / MILO Source:** `FORMAL_N3/CierreAislado6M_8_55.lean` (L69–L217, Sección 8.55)  
**Verificación formal / Formal Verification:** Lean `4.36.0` + Mathlib (`EXIT_CODE = 0`, `0` errores, `0` advertencias, `0 sorry`, `0 sorryAx`, sin `native_decide`, `0` axiomas en el extracto puro)

---

## Español

### Enunciado del Teorema #980 (`f1_13`)
El **Teorema #980 de MILO** certifica en el núcleo de Lean 4 (`0` axiomas, sin `Nat.sqrt` y sin `native_decide`) que
$$\mathrm{f1Libre}\; 130\; 10 = \mathrm{true},$$
excluyendo los diez candidatos $g_j = (83\,521 + (2j + 1)^2)/2$ del bloque $j \in \{130, \dots, 139\}$ (desde $g_{130} = 75\,821$ hasta $g_{139} = 80\,681$, $3\,000$ pares $(r_0, q)$ evaluados) en la franja aislada $1 \le N_* \le 6\,034\,536$ del sector $17 \mid m_G$ con $N_* \bmod 17$ no residuo cuadrático.

### Motores estructurales incluidos
1. **Identidades de normas 6M (`identidades_normas_6M`):** $2312 N_* = 8(K_1^2 + L_1^2)$, $g^2 = 289 N_* + 8 K_1^2$ y $L_1^2 = g^2 - 9 K_1^2$.
2. **Reducción algebraica módulo 289 (`mod289_identidad_61`):** $8 \cdot 61^2 = 103 \cdot 289 + 1$ y factorización exacta $8(K - 61g)(K + 61g) = -(g^2 - 8K^2) - 289(103g^2)$.
3. **Corrección universal de la criba (`pasaQR6M_sq`) y de `allRange` (`allRange_sound`):** todo cuadrado $L^2$ pasa simultáneamente los 15 módulos $\{16, 9, 5, 7, 11, 13, 19, 23, 29, 31, 37, 41, 43, 47, 53\}$.
4. **Cuantificación y testigos (`bloque_f1_13_cuantificado`, `testigos_candidatos_f1_13`):** desglose exacto en SymPy de los $3\,000$ pares ($1\,194$ por $9K^2 > g^2$, $1\,804$ por criba QR, $1$ por rango $N_*$, $1$ por filtros $N_*$, `0` impactos).
5. **Teorema Maestro (`teorema_980_maestro`):** integración unificada de todos los motores.

### Delimitación honesta del alcance
Este paquete certifica de forma incondicional el Teorema `#980` (`f1_13`) y sus cinco motores estructurales. Permanecen abiertos el cierre global de Nivel 3 ($N_3$), el problema $8/9$ positivo, un segundo $7/9$ distinto de `AB1` y el problema general $9/9$ estrictamente positivo ($\omega(E) \ge 4$).

---

## English

### Statement of MILO Theorem #980 (`f1_13`)
**MILO Theorem #980** certifies in the Lean 4 kernel (`0` axioms, without `Nat.sqrt` or `native_decide`) that $\mathrm{f1Libre}\; 130\; 10 = \mathrm{true}$, ruling out all ten Formula-1 candidates $g_j = (83\,521 + (2j + 1)^2)/2$ for $j \in \{130, \dots, 139\}$ ($3\,000$ pairs $(r_0, q)$) in the isolated strip $1 \le N_* \le 6\,034\,536$ of the $17 \mid m_G$ sector.

### Included Structural Engines
1. **6M norm identities (`identidades_normas_6M`):** $2312 N_* = 8(K_1^2 + L_1^2)$ and $L_1^2 = g^2 - 9 K_1^2$.
2. **Mod-289 algebraic reduction (`mod289_identidad_61`):** $8 \cdot 61^2 = 103 \cdot 289 + 1$.
3. **Universal soundness of the 15-modulus quadratic sieve (`pasaQR6M_sq`) and `allRange_sound`.**
4. **Quantified block exclusion (`bloque_f1_13_cuantificado`) and exact witnesses** independently audited in SymPy (`3 000` pairs, `0` hits).
5. **Master Theorem (`teorema_980_maestro`):** unified integration of all engines.

### Honest Scope
This package unconditionally certifies Theorem `#980` and its five structural engines. Global closure of Level 3 ($N_3$), the positive $8/9$ problem, a second $7/9$ distinct from `AB1`, and the general strictly positive $9/9$ problem ($\omega(E) \ge 4$) remain open.

---

## Contenido del paquete (12 archivos exactos)

1. `Articulo_Cientifico_Teorema_980.pdf` y `Articulo_Cientifico_Teorema_980.tex`
2. `Demostracion_Completa_Teorema_980.pdf` y `Demostracion_Completa_Teorema_980.tex`
3. `README.md`
4. `Teorema980BloqueF1_13.lean` (extracto puro del Teorema `#980`, `0` axiomas)
5. `Teorema980BloqueF1_13Verificado.lean` (verificación completa con 5 motores y Teorema Maestro)
6. `VERIFICACION_FINAL_LEAN.txt` y `verificacion_lean_registro.txt`
7. `lakefile.lean`, `lake-manifest.json` y `lean-toolchain`
