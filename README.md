# PlutoEqManualNum

[English Version](#english-version) | [Magyar Változat](#magyar-változat)

---

## English Version

`PlutoEqManualNum` is a lightweight Julia package designed specifically for **Pluto.jl** notebooks. It enables manual equation numbering, clickable cross-referencing inside Markdown cells, and automatically generates a bilingual clickable list of equations with optional descriptions in the exact order they were executed.

### Key Features
* **Single Backslash (`\`) Support:** Thanks to the `L"..."` string macro, you can write LaTeX commands with single backslashes instead of escaping them with `\\`.
* **Manual Numbering:** You explicitly set the equation tag (e.g., `"1"`, `"4.2"`, `"1.1a"`, `"A.1"`), avoiding unexpected renumbering when Pluto re-evaluates reactive cells.
* **Descriptions in Index:** Attach a short description to any equation so the index reads like a structured equation directory.
* **Bilingual Equation List (`:hu` / `:en`):** Render the list of equations in Hungarian (`:hu`, default) or English (`:en`), with anchor links that jump straight to the equation cell.
* **Flexbox Alignment:** Equations are centered via flexbox while the manual equation number stays aligned on the right.

### Installation & Loading in Pluto

Install and load the package directly from GitHub:

```julia
begin
    import Pkg
    Pkg.add(url="https://github.com/bakosmatrix/PlutoEqManualNum.git")
    using PlutoEqManualNum
end
```

### Functions & API Reference

| Exported Symbol | Purpose |
| :--- | :--- |
| `tex(latex_string, label, manual_num, desc="")` | Displays a numbered LaTeX equation with `id=label` and registers `(manual_num, desc)`. |
| `ref(label)` | Returns a clickable `<a href='#label'>(num)</a>` link for use inside `md"""..."""`. |
| `table_of_equations(lang=:hu)` | Renders a clickable list of registered equations in `:hu` or `:en`. |
| `reset_eqs!()` | Clears all stored equations and resets the execution order. |
| `@L_str` | Returns the raw string literal `L"..."` so single backslashes remain intact. |

### Examples

#### Example 1: Basic Equation and Cross-Reference
```julia
tex(L"E = mc^2", "einstein", "4.2")

md"""
The cornerstone of relativity is equation $(ref("einstein")).
"""
```

#### Example 2: Equations with Descriptions
```julia
tex(L"C_{-k}\(=\overline{C_{k}}\)", "complex_conjugate", "13", "The complex conjugate function")
tex(L"F = m\ddot{x} + c\dot{x} + kx", "damped_oscillator", "14", "Damped harmonic oscillator equation")

md"""
Equations $(ref("complex_conjugate")) and $(ref("damped_oscillator")) are used throughout the derivation.
"""
```

#### Example 3: Sub-numbering, Fractions, and Appendix Tags
```julia
tex(L"G(s) = \frac{\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}", "tf_second_order", "2.1a", "Second-order plant transfer function")
tex(L"T(s) = \frac{G(s)}{1 + G(s)H(s)}", "tf_closed_loop", "2.1b", "Unity/feedback closed-loop transfer function")
tex(L"\int_{-\infty}^{\infty} e^{-x^2}\,dx = \sqrt{\pi}", "gauss_integral", "A.1", "Gaussian integral identity")

md"""
Starting from $(ref("tf_second_order")), closing the loop yields $(ref("tf_closed_loop")), evaluated with $(ref("gauss_integral")).
"""
```

#### Example 4: Matrices and Multi-term Expressions with `@L_str`
```julia
tex(L"\begin{bmatrix} \dot{x}_1 \\ \dot{x}_2 \end{bmatrix} = \begin{bmatrix} 0 & 1 \\ -\omega_0^2 & -2\zeta\omega_0 \end{bmatrix} \begin{bmatrix} x_1 \\ x_2 \end{bmatrix}", "state_space", "5", "State-space representation")

md"""
Writing the dynamics in state space gives $(ref("state_space")).
"""
```

#### Example 5: Table of Equations in English and Hungarian
```julia
# English list of equations
table_of_equations(:en)

# Hungarian list of equations (default)
table_of_equations(:hu)
table_of_equations()
```

#### Example 6: Handling Unregistered Labels and Resetting State
```julia
# Before a label is registered, ref() returns "(?)"
md"""
Forward reference to a later equation: $(ref("future_eq")).
"""

# Later in the notebook
tex(L"y[n] = \sum_{k=0}^{M} b_k x[n-k]", "fir_filter", "8", "Finite impulse response filter")

# Clear all recorded equations when starting a fresh section
reset_eqs!()
table_of_equations(:en)
```

---

## Magyar Változat

A `PlutoEqManualNum` egy könnyen használható Julia csomag, amelyet kifejezetten **Pluto.jl** notebookokhoz terveztek. Lehetővé teszi a matematikai egyenletek kézi sorszámozását, a `md"""..."""` szövegekben való kattintható hivatkozást, valamint egy leírásokkal ellátott, kétnyelvű (`:hu` / `:en`) egyenletjegyzék generálását a futtatási sorrendben.

### Főbb jellemzők
* **Szimpla visszaperjel (`\`) támogatás:** Az `L"..."` makrónak köszönhetően a LaTeX-kifejezésekben szimpla visszaperjeleket írhatsz dupla visszaperjelek (`\\`) helyett.
* **Kézi számozás:** Te adod meg az egyenlet sorszámát vagy azonosítóját (pl. `"1"`, `"4.2"`, `"1.1a"`, `"A.1"`), így a Pluto reaktív újrafuttatásai nem borítják fel a számozást.
* **Magyarázó leírások:** Minden egyenlethez fűzhetsz rövid leírást, így a lista áttekinthető egyenletjegyzékké válik.
* **Kétnyelvű egyenletjegyzék (`:hu` / `:en`):** A lista megjeleníthető magyarul (`:hu`, alapértelmezett) vagy angolul (`:en`), az elemekre kattintva pedig az oldal a megfelelő egyenlethez ugrik.
* **Flexbox elrendezés:** Az egyenlet középre igazítva jelenik meg, míg a kézi sorszám a jobb szélen marad.

### Telepítés és betöltés a Pluto notebookban

A csomag telepítése és betöltése közvetlenül a GitHubról:

```julia
begin
    import Pkg
    Pkg.add(url="https://github.com/bakosmatrix/PlutoEqManualNum.git")
    using PlutoEqManualNum
end
```

### Függvények és exportált elemek

| Exportált elem | Feladat |
| :--- | :--- |
| `tex(latex_string, label, manual_num, desc="")` | Megjeleníti a sorszámozott LaTeX-egyenletet `id=label` horgonnyal, és elmenti a `(manual_num, desc)` adatokat. |
| `ref(label)` | Kattintható `<a href='#label'>(szám)</a>` hivatkozást ad vissza `md"""..."""` cellákhoz. |
| `table_of_equations(lang=:hu)` | Kattintható listát jelenít meg a regisztrált egyenletekből `:hu` vagy `:en` nyelven. |
| `reset_eqs!()` | Törli a tárolt egyenleteket és a sorrendi nyilvántartást. |
| `@L_str` | Az `L"..."` stringliterált változatlanul adja vissza, megőrizve a szimpla visszaperjeleket. |

### Példák

#### 1. példa: Alapvető egyenlet és hivatkozás
```julia
tex(L"E = mc^2", "einstein", "4.2")

md"""
A relativitáselmélet alapköve a $(ref("einstein")) egyenlet.
"""
```

#### 2. példa: Egyenletek leírással
```julia
tex(L"C_{-k}\(=\overline{C_{k}}\)", "complex_conjugate", "13", "Komplex konjugált függvény")
tex(L"F = m\ddot{x} + c\dot{x} + kx", "damped_oscillator", "14", "Csillapított harmonikus rezgés egyenlete")

md"""
A levezetés során a $(ref("complex_conjugate")) és a $(ref("damped_oscillator")) összefüggéseket használjuk.
"""
```

#### 3. példa: Alszámozás, törtek és függelék-jelölések
```julia
tex(L"G(s) = \frac{\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}", "tf_second_order", "2.1a", "Másodrendű szakasz átviteli függvénye")
tex(L"T(s) = \frac{G(s)}{1 + G(s)H(s)}", "tf_closed_loop", "2.1b", "Visszacsatolt zárt körű átviteli függvény")
tex(L"\int_{-\infty}^{\infty} e^{-x^2}\,dx = \sqrt{\pi}", "gauss_integral", "A.1", "Gauss-integrál azonossága")

md"""
A $(ref("tf_second_order")) egyenletből kiindulva a zárt kör átviteli függvénye $(ref("tf_closed_loop")), amelyet a $(ref("gauss_integral")) integrállal értékelünk ki.
"""
```

#### 4. példa: Mátrixok és összetettebb kifejezések `L"..."` stringgel
```julia
tex(L"\begin{bmatrix} \dot{x}_1 \\ \dot{x}_2 \end{bmatrix} = \begin{bmatrix} 0 & 1 \\ -\omega_0^2 & -2\zeta\omega_0 \end{bmatrix} \begin{bmatrix} x_1 \\ x_2 \end{bmatrix}", "state_space", "5", "Állapottér-egyenlet")

md"""
A rendszer állapottér-leírása a $(ref("state_space")) alakban írható fel.
"""
```

#### 5. példa: Egyenletjegyzék magyarul és angolul
```julia
# Magyar egyenletjegyzék (alapértelmezett)
table_of_equations()
table_of_equations(:hu)

# Angol egyenletjegyzék
table_of_equations(:en)
```

#### 6. példa: Nem regisztrált címkék és a számláló nullázása
```julia
# Még nem regisztrált címke esetén a ref() "(?)" hivatkozást ad
md"""
Előremutató hivatkozás a későbbi egyenletre: $(ref("kesobbi_egyenlet")).
"""

# Későbbi egyenlet felvétele
tex(L"y[n] = \sum_{k=0}^{M} b_k x[n-k]", "kesobbi_egyenlet", "8", "Véges impulzusválaszú (FIR) szűrő")

# Nyilvántartás törlése új fejezet vagy kísérlet indításakor
reset_eqs!()
table_of_equations(:hu)
```

---
Created by / Készítette: **Bakos György**