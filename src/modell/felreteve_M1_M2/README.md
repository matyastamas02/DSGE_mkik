# Félretéve: M2 (üzleti beruházás) és M1 (BGG-alapú `chi`)

2026-12-03 · **ezzel a kóddal most nem dolgozunk.**

> **A végleges modell Samu `v184`-es modellje** (`jv_dsge_helyi.mod`, illetve makrók nélkül `jv_dsge_kozponti.mod`; a repón kívül, Samu `codex/rogzites_v184/` mappájában). **A bírálónak küldött technikai leírásnak ehhez kell egyeznie.** Az itt leírt kód a v13-hoz készült, és nincs benne a végleges modellben.

## Mi tartozik ide

| Elem | Hol van | Megjegyzés |
|---|---|---|
| **M2: `-DBIZBER=1`** | `src/modell/1_fo_vonal_jv/jv_dsge_v13.mod`: fejléc 15. pont; makrók a 260. sor körül; egyenletek a `@#if BIZBER == 1` ágakban | alapból KI; a v13-on belül maradt, mert a makróágak onnan nem emelhetők ki |
| **M1: `-DCHIBGG=1`** | ugyanott: fejléc 16. pont; makrók a 270. sor körül; a `@#if CHIBGG == 1` ág | alapból KI |
| M1 kalibráció: `kalib_chi_bgg.m` | **ebben a mappában** | kimenet: `output/tables/t74_chi_bgg.csv` |
| Ellenőrzés | `src/modell/1_fo_vonal_jv/futtato/check_v13.m`: K17; futások `u_biz*`, `u_chi*` | |
| Regiszter | `docs/regiszter/allitasok.csv`: `F21` (M2), `F22` (M1); őrök a `smoke_test.m`-ben (`t69f`, `t74`) | |
| Commitok | `e40ac47` (M2), `eec88e4` (M1) | |

**M1 röviden.** A felár tőkeáttétel-rugalmassága a BGG-szerződésből, a hiteles cégek tőkeáttételére számolva: `chi` = 0,050 / 0,045 / 0,042 (E / D / L). Ez közel van a végleges modell 0,04-es értékéhez, a hatása kicsi: a v13-on a GDP 16–20. évi hatása 0,17%-ról 0,16%-ra megy. A végleges modellbe nem kell; ha a bíráló kérdezi a `chi` forrását, ez a válasz.

A jegyzet többi része az M2-ről szól.

---

# M2: csak az üzleti beruházás reagáljon a felárra

Csapatdöntés (2026-12-03): a bírálónak most küldött anyagba **nem építjük be**. Ez a rész azt rögzíti, mire való, és mit kell majd vele csinálni.

## Röviden

- **Mi a gond, amit megold:** a modellben a teljes beruházás reagál a vállalati felár csökkenésére, a GDP 26,7%-a. Ebben lakás- és állami beruházás is van, amelyet nem a vállalati hitelkamat finanszíroz. Ezért a modell túlbecsli a tőkemélyítést, és vele az euró kibocsátási hatását.
- **Hol van:** a `jv_dsge_v13.mod` `-DBIZBER=1` kapcsolója (alapból KI), commit `e40ac47`. Állítás: `F21`. Futtató: `src/modell/1_fo_vonal_jv/futtato/check_v13.m` (K17).
- **Mekkora a hatása:** Samu `v184`-es központi modelljén a kibocsátási eredmények kb. a felükre esnek, a fogyasztási eredmények nőnek (lásd 3.).
- **Mi a teendő később:** a végleges modellbe átültetni, kapcsolóként, regiszter-sorral és őrrel. Addig a leírásban és a tanulmányban **korlátként** kell szerepelnie.

## 1. Miért kell

**Az első Fable-review S1 pontja (2026-11-12): a tőkehányad és a beruházási hányad nem fér össze.**
- A modell tőkehányada kb. 0,23, a beruházási hányada (`si`) 0,267.
- Ebből $K/Y = s_i/\delta \approx 10{,}7$ negyedév.
- A tőke bruttó hozama így kb. $0{,}233/10{,}7 \approx 2{,}2\%$ negyedévente. Ez kisebb, mint $r + \delta \approx 3{,}5\%$.
- Az ilyen állandósult állapot dinamikusan nem hatékony: minden tőkemélyítés több fogyasztásba kerül, mint amennyit hoz. Egy bíráló ezt percek alatt kiszámolja.

**A feloldás:** a beruházásnak csak az üzleti (S11) része reagál a felárra.
- Az üzleti rész: $0{,}582 \cdot 0{,}267 \approx 0{,}155$ a GDP arányában.
- Ezzel $K/Y \approx 6{,}2$, a bruttó hozam kb. 3,8%, ez már összhangban van $r + \delta$-val.
- A nem üzleti tőke (lakás, állami) rögzített termelési tényező.

**A második Fable-válasz (2026-11-16) M2 pontja:** a v13-on ez a GDP-hatás előjelét fordította (0,17% → −0,05%, 16–20. év). A fogyasztási hatás közben nőtt (0,50% → 0,57%).

## 2. Hogyan van megvalósítva (v13, `-DBIZBER=1`)

A tőke jövedelemhányada két részre bomlik: az üzleti tőke ($\zeta^b_j$) reagál a felárra, a rögzített rész ($\zeta^f_j$) nem.

$$\zeta^b_j = s_{ib}\,\zeta_j, \qquad \zeta^f_j = \zeta_j - \zeta^b_j$$

A rögzített tényező árnyékára $wz_{j,t} + z_{j,t}/\rho_{kz}$. Típusonként két sor változik, és a kiadási oldal:

$$mc_{j,t} = \zeta^b_j\,rk_{j,t} + (1-\zeta^b_j)\,wz_{j,t} + \zeta^f_j\,\frac{z_{j,t}}{\rho_{kz}} - a_t$$

$$z_{j,t} = \frac{\rho_{kz}\,\zeta^b_j\,(rk_{j,t} - wz_{j,t}) + y_{j,t} - a_t}{1-\zeta^f_j}$$

$$y_t = s_c\,c_t + s_i\bigl(s_{ib}\,ii_t + (1-s_{ib})\,n_{bc}\,c_t\bigr) + s_g\,g_t + s_x\,xx_t - s_m\,im_t$$

A hazai végső keresletben ($y^d$) ugyanígy a beruházás súlya.

**A paraméterek:**
- $s_{ib}$ (`-DSIB`, alap 0,582): az S11 bruttó állóeszköz-felhalmozása az összes beruházás arányában. Forrás: Eurostat `nasa_10_nf_tr` P51G S11 / `nama_10_gdp` P51G, HU 2017–2025 átlag; sáv 0,540–0,612.
- $n_{bc}$ (`-DNBC`, alap 0): ennyiszer követi a nem üzleti beruházás a fogyasztást. A 0 exogén; a 0,42 a lakásberuházás része (Fable-érzékenység).

**Ellenőrzés (`check_v13.m`, K17):**
- $s_{ib} = 1$ mellett bitre a kapcsoló nélküli modell;
- a Fable-futás 0,0002-n belül visszajön;
- BK 74/74.

A tőkehozam állandósult értéke változatlan: $\zeta^b\,G\,\delta/(s_{ib}\,s_i) = \zeta\,G\,\delta/s_i$.

## 3. A hatás Samu végleges modelljén (v184, saját próbafutás, 2026-12-03)

Az átültetés ugyanez a hat sor plusz a két kiadási súly a `jv_dsge_kozponti.mod`-ban. $s_{ib} = 1$ mellett bitre a `v184` pályáját adja. A próbafájl a Fable-csomagban van (`Downloads/fable_v184_review/sajat_futasok/kozponti_plusz_bizber.mod`), a repóban nincs, mert Samu modellje sincs itt.

% eltérés az euró nélküli pályától. Az első szám a belépés utáni 3–5. év (21–32. negyedév), a második a belépés utáni 16–20. év (73–92. negyedév). A diszkontált fogyasztás évi 4%-kal diszkontált.

| | exportáló KKV | belpiaci KKV | nagyvállalat | GDP | fogyasztás | diszkontált fogyasztás |
|---|---|---|---|---|---|---|
| v184 központi | 0,53 / 0,60 | 0,81 / 0,72 | 0,40 / 0,36 | 0,62 / 0,73 | 0,24 / 0,54 | 0,48 |
| + M2 ($s_{ib}$ = 0,582) | 0,20 / 0,21 | 0,44 / 0,35 | 0,19 / 0,15 | 0,27 / 0,30 | 0,60 / 0,76 | 0,71 |

**Tanulság:**
- a kibocsátási eredmények (szegmensek, GDP) kb. a felükre esnek;
- a fogyasztás és a jólét nő;
- a szegmenssorrend (belpiaci KKV > exportáló KKV ≈ nagyvállalat a 3–5. évben) nem változik;
- a GDP itt pozitív marad, a v13-mal ellentétben.

## 4. Mit kell addig tenni

1. **A bírálónak küldött leírásban korlátként szerepeljen.** Javasolt mondat: „A modellben a teljes beruházás reagál a vállalati felárra, beleértve a lakás- és az állami beruházást. Ez a tőkemélyítést, és vele a kibocsátási hatást, felfelé torzítja. Egy változatban, amelyben csak az üzleti beruházás reagál, a kibocsátási hatások kb. a felükre esnek, a fogyasztási hatás nő.”
2. **A tanulmányban a kibocsátási számok mellett ugyanez a figyelmeztetés.**
3. **A bíráló visszajelzése után:**
   - átültetni Samu végleges modelljébe kapcsolóként (alapból KI, amíg a csapat másként nem dönt); ehhez Samuval egyeztetni kell, mert az ő fájlja;
   - regiszter-sor (az `F21` mintájára) és SZINT-őr a füsttesztbe;
   - a központi változatba emelés csapatdöntés.

## Hivatkozások

- `src/modell/1_fo_vonal_jv/jv_dsge_v13.mod`, fejléc 15. pont; `src/modell/1_fo_vonal_jv/futtato/check_v13.m` (K17).
- `docs/regiszter/allitasok.csv`: `F21`.
- Az első Fable-review S1 pontja és a második válasz M2 pontja (a Fable-csomagokban, repón kívül).
