# Szakmai alapú kalibráció

Az értékek szakirodalomból és adatból jönnek, nem a modell eredményeiből. A mappa önálló: a `src/modell/0_vegleges_v184/` fájljait csak olvassa. **Javaslat, nem elfogadott kalibráció.**

| fájl | tartalom |
|---|---|
| `parameterek_szakmai.csv` | paraméterenként: v184, szakmai érték, sáv, forrás, megjegyzés. A `valtozatlan` blokkban a v184 marad. |
| `savok.csv` | a sávok szélei, ahogy lefutottak (a szakmai érték körül, egyenként) |
| `hatas.csv` | az euró hatása (%): v184, blokkonként a v184-en, együtt, és a sávok szélein |
| `erzekenyseg.py`, `erzekenyseg.csv` | egyenkénti érzékenység a szakmai értékek körül, minden paraméterre |
| `opten_meres.py`, `opten_meres.csv` | az Opten-paraméterek újramérése (az adat nincs a repóban) |
| `futtat.py`, `futtat_octave.m` | a futtató; Octave-ot és Dynare-t használ (6.0-val készült) |

## Fő eredmény

A belépés utáni 3–5. / 16–20. év, %:

| | exportáló KKV | belpiaci KKV | nagyvállalat | GDP | fogyasztás |
|---|---:|---:|---:|---:|---:|
| v184 | 0,53 / 0,60 | 0,81 / 0,72 | 0,40 / 0,36 | 0,62 / 0,73 | 0,24 / 0,54 |
| szakmai | 0,34 / 0,30 | 0,69 / 0,61 | 0,09 / −0,02 | 0,51 / 0,47 | 0,56 / 0,68 |

- A sorrend (belpiaci KKV, exportáló KKV, nagyvállalat) minden lefuttatott sávszélen megmarad.
- A nagyvállalat eredménye a tőkeáttétel definícióján múlik: a kapcsolt vállalkozásokkal szembeni tartozással együtt 0,46 (16–20. év).
- A fogyasztás a kereskedelmi hatáson múlik: τ = 0 mellett 0,19, τ = 6% mellett 1,16.

## Korlátok

- A források egy részét gépi kivonatból ellenőriztem, nem a teljes szövegből. Hivatkozás előtt az eredetit meg kell nézni.
- A 150 bp-os felár hozamkülönbség, nem oksági becslés. A horvát belépésre becsült relatív szűkülés csak 20–35 bp ([Croatian Sovereign Yield Convergence, 2026](https://www.mdpi.com/1911-8074/20/1/11)).
- A `kap_x` és a `hiteles` továbbra is feltevés.
- A `hatas.csv` Octave + Dynare 6.0 futás; a v184 sora a `t75` tábláéval egyezik.
