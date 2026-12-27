# Szakmai alapú kalibráció

Az értékek szakirodalomból és adatból jönnek, nem a modell eredményeiből. A mappa önálló: a `src/modell/0_vegleges_v184/` fájljait csak olvassa. **Javaslat, nem elfogadott kalibráció.**

| fájl | tartalom |
|---|---|
| `parameterek_szakmai.csv` | paraméterenként: v184, szakmai érték, sáv, forrás, megjegyzés. A `valtozatlan` blokkban a v184 marad. |
| `savok.csv` | a sávok szélei és a bírálat utáni változatok, ahogy lefutottak (a szakmai érték körül, egyenként) |
| `hatas.csv` | az euró hatása (%): v184, blokkonként a v184-en, együtt, és a sávok szélein. `_400`: a 400. negyedév, `_ss`: az állandósult állapot |
| `erzekenyseg.py`, `erzekenyseg.csv` | egyenkénti érzékenység a szakmai értékek körül, minden paraméterre; a súlyok és a GDP-arányok összege megmarad |
| `opten_meres.py`, `opten_meres.csv` | az Opten-paraméterek újramérése (az adat nincs a repóban) |
| `futtat.py`, `futtat_octave.m` | a futtató; Octave-ot és Dynare-t használ (6.0-val készült) |

## Fő eredmény

A belépés utáni 3–5. / 16–20. év, %:

| | exportáló KKV | belpiaci KKV | nagyvállalat | GDP | fogyasztás |
|---|---:|---:|---:|---:|---:|
| v184 | 0,53 / 0,60 | 0,81 / 0,72 | 0,40 / 0,36 | 0,62 / 0,73 | 0,24 / 0,54 |
| szakmai | 0,45 / 0,49 | 0,77 / 0,68 | 0,19 / 0,16 | 0,60 / 0,64 | 0,44 / 0,61 |
| szakmai, kapcsolt hitel nélkül | 0,34 / 0,30 | 0,68 / 0,59 | 0,08 / −0,03 | 0,50 / 0,45 | 0,58 / 0,69 |
| szakmai, továbbeladott áru nélküli költségszerkezettel | 0,38 / 0,42 | 0,73 / 0,68 | 0,25 / 0,19 | 0,62 / 0,65 | 0,48 / 0,64 |

- Az Opten-paraméterek forrása a 2026. szeptember 17-i tisztított állomány. A pénzügyi és a közigazgatási cégek kimaradnak; velük a nagyvállalati tőkeáttétel 1,400 helyett 1,465 lenne.
- A tőkeáttétel (`lev_j`) a kapcsolt vállalkozásoktól kapott kamatozó hitelt is tartalmazza, a hiteles cégek aránya (`sb_j`) nem. Csapatdöntés, 2026-12-26.
- A 16–20. év nem a végállapot: az állandósult GDP-hatás 0,51, a fogyasztásé 0,89.
- A belpiaci KKV előnye a hozamkonvergencián áll: 90 bp-tal az exportáló KKV megelőzi a 16–20. évben (0,42 / 0,40), konvergencia nélkül a belpiaci KKV nem nyer (−0,04).
- A fogyasztás a kereskedelmi hatáson múlik: τ = 0 mellett 0,12, τ = 6% mellett 1,09.

## Eltérés az eredeti képlettől

A köztes import típussúlyaiból (`shm_j`) a v184-ben hiányzik az `(1 − zeta_j)` tényező. A `futtat.py` a szakmai változatokat javított képlettel futtatja, a `.mod` fájlok nem változnak. A hatása legfeljebb 0,02 százalékpont.

## Korlátok

- A források egy részét gépi kivonatból ellenőriztem, nem a teljes szövegből. Hivatkozás előtt az eredetit meg kell nézni.
- A 150 bp-os felár hozamkülönbség, nem oksági becslés. A horvát belépésre becsült relatív szűkülés csak 20–35 bp ([Croatian Sovereign Yield Convergence, 2026](https://www.mdpi.com/1911-8074/20/1/11)).
- A tőkeáttétel kevés cégen múlik: az exportáló KKV-k adósságának 48%-a tíz cégé, nélkülük a `lev_E` 1,389 helyett 1,263; a nagyvállalatoknál a tíz legnagyobb adós aránya 33%, nélkülük a `lev_L` 1,297.
- A `kap_x` és a `hiteles` továbbra is feltevés.
- A 3%-os kereskedelmi hatás költségsokk, nem célérték: a modellben az export ettől csak 0,3%-kal nő.
- A nettó költségszerkezet a továbbeladott árut kiveszi, de a hazai beszállítás importtartalmát nem méri. Ahhoz input–output tábla kell.
- A `hatas.csv` Octave + Dynare 6.0 futás; a v184 sora a `t75` tábláéval egyezik. A `futtat.py` szigorú tűréssel (1e-12) számol: a Dynare alapértéke a `sav_gap_inf_1pp` és a `sav_sov_90bp` végállapotában akár 0,03 százalékpontos hibát hagyott.
