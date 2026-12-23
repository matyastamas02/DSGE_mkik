# CLAUDE.md

Projekt-instrukció a Claude Code számára. Ez a fájl minden munkamenet elején betöltődik.

## A projekt

New Keynesian DSGE modell magyar adatokra, egy Chamber of Commerce megbízásra.
Deadline: 2026. december. Három kollaborátor dolgozik rajta, mind a `main`-en.
A modell kiindulópontja a `docs/modell_vazlat/`-ban lévő összefoglaló —
ez még ötletelés fázisú vitaanyag, a végleges forrás később kerül be ide.

---

## 🏁 VÉGLEGES MODELL (2026-12-03 óta): Samu `v184`-e

**A végleges modell Samu `v184`-es modellje:** `jv_dsge_helyi.mod`, a központi kapcsolókkal `-DTRADE=2 -DZDEC=1 -DRHOZ=0.9 -DZUIP=0.278 -DZEU=0.278`; makrók nélkül `jv_dsge_kozponti.mod`. **2026-12-23 óta a repóban van:** [`src/modell/0_vegleges_v184/`](src/modell/0_vegleges_v184/README.md) (forrás: Samu `codex/rogzites_v184/`, csomag: `Downloads/finalizing_the_model.zip`).

- **`eredeti/`: Samu fájljai változatlanul, a `.mod`-okat NEM írjuk át** (sha256-őr a füsttesztben).
- **`kalibracio/`: a kalibrációs környezet.** Az egyetlen forrás a `parameterek.csv` (oszloponként egy kalibráció, üres cella = v184). A `jv_dsge_kalib.mod` az eredeti másolata, a paraméterek és a forgatókönyv generált include-ból jönnek; a modellblokkja betűre azonos az eredetivel. Futtatás: `kalib_futtat('<oszlop>')`, szabványfutás: `futtato_t75` → `t75`/`t75b` (eredmények 4 ablakban, BK három rezsimben, józansági ellenőrzések). A csapat Excel-jét a `kalib_excel_import.m` vezeti át; az Excel nem kerül a repóba. Állítások: `A39` (regresszió), `F23` (a dec. 18-i Claude-javaslat hatása).
- ⚠ **Ablakjelölés:** a „16–20. év” Samu (és a v13) konvenciójában a 61–80. negyedév, vagyis a belépés után a 13–17. év. A belépéstől számolt 16–20. év a `t75` `_1620` oszlopa.

- **A bírálónak küldött technikai leírásnak ehhez kell egyeznie**, nem a v13-hoz. A leírás repón kívül marad.
- **A v13 és az alábbi kapcsolói összevetésre maradnak.**
- **Az M1 (`CHIBGG`) és az M2 (`BIZBER`) félretéve, nem dolgozunk vele:** `src/modell/felreteve_M1_M2/README.md`. Az M2 a leírásban korlátként szerepel.
- **Fable-review a v184-ről és a leírásról:** `Downloads/fable_v184_review/` (2026-12-03).

---

## 🎯 A FŐ CSAPÁS (2026-11-12 – 2026-12-03): `jv_dsge_v13.mod`

> ⚠ **2026-12-03 óta a végleges modell Samu `v184`-e** (lásd fent). Ez a szakasz a v13-ról szól.

**Minden új munka erre a modellre épül** (`src/modell/1_fo_vonal_jv/jv_dsge_v13.mod`).
A v13 a v12 másolata új kapcsolókkal: a háztartás–euró–fogyasztás rész és a
fiskális blokk javításai, a csapat két bírálata nyomán (2026-11).
**2026-11-16 óta (csapatdöntés) az alap a központi, Fable-konform jelölt:**
`PRESET=2` + `SOVCSAT=2` + `KODJAV=1` (három kis kódjavítás a Fable-review
„apró” listájáról). A v12-vel bitre azonos régi alap: `-DPRESET=0 -DSOVCSAT=1 -DKODJAV=0`.
Az alap számai (16–20. év): GDP 0,17%, GNI 0,42%, fogyasztás 0,50%, belpiaci KKV
0,45%, nagyvállalat 0,19%, exportáló KKV 0,06%; tartósan GDP 0,09%, fogyasztás 0,72% (`F20`).

| Kapcsoló | Mit jelent |
|---|---|
| `-DSSKONZ=1` | konzisztens kalibráció: a tőke- és az importhányad szintje a nemzeti számlákból (Eurostat S11, OECD ICIO), a típusok közti különbség az Optenből |
| `-DFISCK=1` | közös fiskális blokk: forint- és devizaadósság, mért külföldi tulajdon (ÁKK), többéves állampapír, adósságszabály |
| `-DNWKAM=1` / `-DLEVKAM=1` | a nettóvagyon-javítás csak a felárat hordozó kötelezettségrészre (Opten 0,52 / 0,52 / 0,51), illetve a tőkeáttétel a kamatozó adósságra. ⚠ A `NWKAM` Fable szerint nem következetes, a `LEVKAM` a helyes forma |
| `-DSBAR=1` | a felárcsökkenés csak a hitellel rendelkező cégek tőkéjén hat (Opten 0,60 / 0,40 / 0,47) |
| `-DDRULE=1` | célpályás adósságszabály (a végállapot nem függ a szabály sebességétől) |
| `-DBIZBER=1` | **(2026-11-18, M2, alapból KI — 2026-12-03 óta FÉLRETÉVE, `src/modell/felreteve_M1_M2/`)** csak az üzleti (S11) beruházás reagál a felárra, a nem üzleti tőke rögzített tényező (`-DSIB` 0,582, `-DNBC`); 16–20. év GDP −0,05%, GNI 0,21%, fogyasztás 0,57% (`F21`) |
| `-DCHIBGG=1` | **(2026-11-18, M1, alapból KI — 2026-12-03 óta FÉLRETÉVE)** a felár tőkeáttétel-rugalmassága a BGG-szerződésből: `chi` 0,050 / 0,045 / 0,042 (`felreteve_M1_M2/kalib_chi_bgg.m` → `t74`); 16–20. év GDP 0,16% (`F22`) |
| `-DHHB=1\|2` | hitelfelvevő háztartás: puha korlát, illetve törlesztési korlát. ⚠ Az `1`-es formát Fable elvetette, a `2`-es a javasolt |
| `-DSZOCHO=1` | a kamatmegtakarítás visszaadása szochón keresztül (forgatókönyv) |
| `-DSHLNORM=1\|2` | a munkasúlyok összege 1 |
| `-DSIGW` · `-DNUB` · `-DEXPEL` | érzékenység: vagyonhatás, a külső zárás rugalmassága, exportrugalmasság |
| `-DSWAPED=1` | kísérlet: a két KKV-típus pénzügyi paramétereinek cseréje |
| `-DPRESET=1\|2` | előbeállítás: **2 = központi jelölt, Fable-konform** (`SSKONZ FISCK LEVKAM DRULE SBAR` + mért felárbontás, `nu` 0,0025); 1 = összevetés, régi alakok (`SSKONZ FISCK NWKAM` + mért felárbontás) |

- **Futtató:** `futtato/check_v13.m` → `t69`–`t69f` (63 futás, K1–K15).
  **Állítások:** `A37` (tiszta bővítés), `F18` (a jelöltek eredményei).
- **Amit ez megváltoztat** (16–20. év, eltérés az euró nélküli pályától, %):

  | | GDP | GNI | fogyasztás | belpiaci KKV | nagyvállalat | exportáló KKV |
  |---|---:|---:|---:|---:|---:|---:|
  | v12 alap | 0,39 | 0,39 | −0,48 | 0,35 | 0,17 | 0,12 |
  | **v13 alap 2026-11-16 óta** (`PRESET=2` + `SOVCSAT=2` + `KODJAV=1`) | **0,17** | **0,42** | **0,50** | **0,45** | **0,19** | **0,06** |
  | központi, Fable-konform (`PRESET=2`, `SOVCSAT=1`, `KODJAV=0`) | **0,09** | **0,38** | **0,69** | **0,51** | **0,18** | **−0,00** |
  | összevetés: régi alakok (`PRESET=1`) | 0,38 | 0,69 | 0,69 | 0,89 | 0,24 | 0,03 |

  - a fogyasztás a konzisztens kalibrációval pozitív lesz (a v12 negatív
    fogyasztása a tőke- és importhányad ellentmondásából jött);
  - a sorrend mindkét változatban: belpiaci KKV > nagyvállalat > exportáló KKV —
    ez **feltétel, nem eredmény**: a modellben nincs az exportálók euróhaszna
    (tranzakciós költség, árfolyamkockázat), és a különbség a keresleti oldalból jön;
  - a felárbontás hitelkockázati része egynapi pillanatkép: **sáv 0,28–0,56**, a 0,38 csak középpont;
  - a **szintek feltevésfüggők** (a GDP 16–20. évi hatása a vizsgált
    változatokban 0,01–0,45%), pontszámként nem közölhetők, csak sávként.
- **Ami bizonytalan**, nagyság szerint: a hiteles cégek tőkearánya (`SBAR`), a
  vagyonhatás erőssége (`SIGW`), az exportrugalmasság (`EXPEL`), a felár
  felbontása (egynapi piaci pillanatkép), a nettóvagyon-javítás formája, a
  háztartási hitel paraméterei. Részletesen: `F18` és a
  `docs/modszertan/modell_verziok_osszefoglalo.md` v13-szakasza.
- **Új blokkot vagy kapcsolót a v13-ba teszünk.** A v12 változatlanul megmarad,
  összevetésre.

---

## A v12 (2026-11-07 – 2026-11-12 a fő csapás): `jv_dsge_v12.mod`

> ⚠ **2026-11-12 óta a fő modell a `jv_dsge_v13.mod`** (lásd fent). A v13 alapból
> bitre a v12; ez a szakasz a v12 saját alapértelmezéseiről szól.

**Minden új munka erre a modellre épül** (`src/modell/1_fo_vonal_jv/jv_dsge_v12.mod`).
A v12 a v11 másolata három új alapértelmezéssel. A döntést MPT hozta egy külső
reviewer ajánlása nyomán (2026-11):

| Kapcsoló | Alap | Mit jelent |
|---|---|---|
| `-DACCFORM=1` | B-forma | a hitelhozzáférés **tőkeköltség-ékként** hat (`efp = efpA − μ·acc`), nem additív beruházási tagként; `μ` a reviewer Opten-mérése (E 0,0051, D 0,0116) |
| `-DEXPJV=1` | JV-exportegyenlet | `x_j = hx·x_j(−1) − μx·(p_j − rer)`, az `(1−hx)` súly nélkül |
| `-DNWFIX=1` | javított nettóvagyon-egyenlet | az adósság után a szuverén és a banki felár is levonódik (`γ_nw = ω_nw·β`) |

- **Kikapcsolva** (`-DACCFORM=0 -DEXPJV=0 -DNWFIX=0`) **bitre a v11**. A v11
  változatlanul megmarad, összevetésre.
- **Futtató:** `futtato/check_v12.m` → `t68`–`t68c`. **Állítások:** `A36`
  (tiszta bővítés, a reviewer 184 számából 182 visszajön, a két eltérés az ő
  kerekítése), `F17` (eredmények).
- **Amit ez megváltoztat:**
  - az euró GDP-hatása a 16–20. évben **0,52% (v11) → 0,39% (v12)**, sáv 0,23–0,56%;
  - a hitelhozzáférési csatorna hozzájárulása **+0,6 pp (A-forma) → +0,006 pp (B-forma)**;
  - a KKV-küszöb (`F01`, `A22`, `(λ·ω)* = 500`) az A-formáról szól, **a v12-ben
    nem értelmezett**;
  - a fiskális eredmények (`A32`–`A35`, `F12`–`F16`) 2026-11-08 óta a v12-n vannak
    (`check_*_v12.m` → `t73`, `t70`–`t71`); az F13 fogyasztási előjele és az F15 mechanizmusa
    megfordult, a v11-es értékek a megjegyzésekben (a `t65`–`t67` őrei alatt).
- **Új blokkot vagy kapcsolót a v12-be teszünk**, nem a v11-be. A v11 régi
  ágait csak összevetésre futtatjuk.

---

## 👉 ELŐSZÖR: `ALLAPOT.md` (generált)

**Az „mit állítunk ma / mi a státusza / mit vontunk vissza" kérdésre az
[`ALLAPOT.md`](ALLAPOT.md) a válasz**, nem ez a fájl és nem a `docs/`.
Generált, kézzel nem szerkeszthető:

```
matlab -batch "cd('src/4_infra'); smoke_test"      # az őrök futnak, t00_orok.csv
python src/4_infra/13_allapotlap.py                # ALLAPOT.md
```

Forrásai: `docs/regiszter/allitasok.csv` (mit állítunk) +
`docs/regiszter/parameterek.csv` (a 91 paraméter metaadata) + az őrök.
**Új eredmény = sor a megfelelő CSV-ben + őr a füsttesztben**, nem új
dátumozott doksi. A generátor kiabál, ha egy „áll" állításnak nincs őre,
ha egy őr megbukott, vagy ha egy állítás nem létező őrre hivatkozik.

> **SZINT-ŐR SZABÁLY:** ha egy állítás **számot mond**, az őrnek *arra a
> számra* kell mennie, nem csak a relációra. Egy „L > E > D" sorrend-őr
> mellett a „2,34 > 1,94 > 1,72" szintek némán elavulhatnak — a szöveg és
> az adat pont így csúszik szét. (Ez a rés 2026-08-16-án derült ki; azóta
> `t37`/`t47`/`t48b`/`t50` mind kapott SZINT-őrt.)

Az alábbi szakasz a **háttér és a munkamódszer** — az aktuális számokat az
`ALLAPOT.md` viszi.

---

## Publikált bemutatók (Artifact) — frissíthetők, kommentelhetők

Két oldal él, és **az MPT kommentel rájuk** — a kommentek a repóba is
átvezetendők, nem csak megválaszolandók.

| Oldal | URL | Kinek |
|---|---|---|
| **Három vállalat, egy valuta** — technikai végigvezetés | `https://claude.ai/code/artifact/029d01e0-500f-49b9-95d8-6548f5a6758e` | szakmai közönség |
| **Az euró és a magyar KKV-k** — vezetői összefoglaló | `https://claude.ai/code/artifact/7c226eaf-34fa-42bb-b221-b683154d4854` | MKIK |

**Frissítés új munkamenetből:** az `Artifact` eszköznek át kell adni a fenti
`url`-t, különben ÚJ artifactot hoz létre a meglévő frissítése helyett.
A kommentek olvasása/válaszolása: `action: "comments"` és `"reply"`.

⚠ **Négy komment már négy valódi találatot hozott** (2026-08-24) — kettő
hibát a bemutatóban, egy hiányzó módszertani leírást, egy pedig új irodalmat.
Mind a négy fel van vezetve a
[`docs/terv/2026-08-21_korlatok_es_teendok.md`](docs/terv/2026-08-21_korlatok_es_teendok.md)-be.
**A szabály, ami ebből lett: prezentációba menő szám ugyanúgy menjen át az
állítás-regiszteren, mint egy állítás** — a `phi_E`/`phi_D` hibát a regiszter
elfogta volna, csak nem futtattam át rajta.

---

## ⚠ ÁLLAPOT — 2026-08-12. EZT OLVASD EL ELŐSZÖR

### A fő modell: `src/modell/1_fo_vonal_jv/jv_dsge_v09_access.mod` (Jakab–Világi mag). NEM az EAGLE.

> ⚠ **2026-11-07 óta a fő modell a `jv_dsge_v12.mod`** (lásd a fájl tetején:
> „A FŐ CSAPÁS”). Ez a szakasz a 2026-08-12-i állapot, történetként marad.

A repóban **két modellvonal** él. A `kkv_dsge_*` az EAGLE-vonal
(referencia/robusztusság), a `jv_dsge_*` a Jakab–Világi vonal (**fő**).
2026-08-12-ig a legfejlettebb modell az EAGLE-magon volt — miközben a
csapat 2026-07-13-án azzal az érvvel döntött a JV mellett, hogy annak
paraméterei magyar adaton **becsültek**. Ez azóta rendben van: a JV-vonal
négy lépcsőben utolérte (`v06` → `v07_3type` → `v08_3type_arak` →
`v09_access`). A v09 **alapértelmezett `OPTEN=0` ága** 18/18 BK-stabil.

> **BK-KORREKCIÓ — 2026-08-24:** a korábbi „36/36 BK” megállapítás
> téves volt: az `oo_.deterministic_simulation.status` csak a
> perfect-foresight solver sikerét jelzi. A valódi terminális lokális
> Dynare `check` szerint a `t47` 36/36 PF-megoldása közül 9/36 BK-stabil:
> `OPTEN=0` 9/9 (13 instabil gyök / 13 előretekintő változó), míg az
> `OPTEN=1/2/3` ágak 0/27 (15/13). Ezeken az ágakon az `ACCSCALE=100`
> pont-eredmények nem interpretálhatók. A `t48b`, `t51`, `t52b` és `t53b`
> közölt küszöbpontjai viszont külön ellenőrizve BK-érvényesek.

### A projekt visszatérő hibamintázata — EZT MUSZÁJ TUDNI

**Hatszor fordult már elő, hogy egy horgonyzatlan paraméter vitte a fő
szektorális eredményt, miközben az aggregált eredmény stabil volt:**
`t_S > t_L` · `chi`-aszimmetria · `ACCSCALE` · IO-alapú `s_kkv` ·
`psi_i` · `eps_ces`.

Ezért a szabály: **minden KKV/nagyvállalat aszimmetriát, aminek nincs
hivatkozott forrása, gyanúsnak kell tekinteni**, és a szektorális
eredményt **küszöbformában** kell közölni (nem pontbecslésként).

### ⚠ AMIT A REGISZTER EDDIG NEM FOGOTT: alapértelmezés-konfliktus

**A `.mod` alapértelmezése két olyan értéket futtat, amit a saját
állítás-regiszterünk visszavont vagy megcáfolt** — és eddig ezt semmi nem
ellenőrizte, mert az őrök az *állításokat* és a *táblákat* nézték, a
*paramétereket* nem:

| # | Állítás | Mit mond | Mit futtat az alapág |
|---|---|---|---|
| `K01` | `V04` **VISSZAVONT** | a 3×-os `chi`-aszimmetria nem áll | `chi` = 0,06 / 0,06 / **0,02** |
| `K02` | `A08` **ÁLL** | a `lev_E = lev_D` kényszer MEGDŐLT | `lev_E = lev_D = 1,6` |

Egyik sem „javítandó hiba": az alapértelmezés cseréje **csapatdöntés**.
Amit a `t54` őr véd, az a **láthatóság** — hogy a konfliktus ne tudjon
némán megszűnni vagy némán keletkezni. Nyilvántartás:
`docs/regiszter/alapertelmezes_konfliktusok.csv`.

⚠ A `K01` nem formai: a `t35` scan szerint a `chi`-sorrend megfordítása
**megfordítja a szegmenssorrendet** (−1,22 pp → +0,74 pp). Vagyis egy
visszavont állítás számai viszik ma az egyik legerősebb aszimmetriát.

### Amit NEM szabad közölni

- **Szegmens-szintű kibocsátást pontbecslésként** — két horgonyzatlan
  paraméter (`eps_ces`, `ACCSCALE`) viszi, mindkettőn fordul az előjel.
- **A `t24`/`s_kkv` IO-számokat** („autóipar 6% hazai köztes input") — a
  mérés hibás, a gyökérok még nyitott: `docs/figyelmeztetesek/FIGYELMEZTETES_io_tabla_gyanus.md`.
- **A `t_S > t_L` feltevést** eredményként — nem azonosítható:
  `docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md`.
- **Szegmens-tőkét/beruházást a v05-ből** — reallokációs maradék.

**Ami jelenleg közölhető:** a terminálisan determinált `OPTEN=0` ágon az
aggregált tartós GDP-hatás **pozitív, +0,52% … +1,18%** (9/9). A korábbi
„+0,27% … +1,04%", majd „+0,3% … +2,9%" sávok visszavontak: az utóbbi
BK-invalid `OPTEN=1/2/3` pontokat is tartalmazott. A `rho_acc=0,9673` pedig
nem empirikus horgony, hanem cégstátusz-leíró statisztika; főként állandó
heterogenitást mér, nem a modell dinamikus szegmensállapotát.
Részletek: `docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md`.

### A projekt AZONOSÍTÁSI ÁLLÁSPONTJA — ezt kell tudni közölni

Három külső bírálati kör (2026-08-16, 08-21) után ez a védhető
megfogalmazás, és ezt érdemes szó szerint használni:

> **Az empirikus adatok az access-csatorna reduced-form hatásait
> azonosítják, de a strukturális `ACCSCALE` paramétert nem. Ezért a
> DSGE-ben az eredmény küszöbfüggő: a KKV-k relatív előnye akkor jelenik
> meg, ha az access-csatorna perzisztenciája és erőssége egy meghatározott
> tartomány fölött van.**

⚠ **2026-08-24-től ez PONTOSÍTHATÓ, és pontosítandó is.** A `λ`/`ω`
szétbontás (`-DLAMSCALE` / `-DOMSCALE`) megmutatta, hogy a modell a
hozzáférési csatorna két rugalmasságát **külön-külön nem is azonosítja** —
csak a **szorzatukat**. A helyes küszöb-objektum tehát `(λ·ω)* = 500` (a
feltételes `rho_acc = 0,9673` változat mellett), és a korábban közölt „22,3" ennek
egyetlen pontja: `√500`. Lásd `A22`, `F01` és
`docs/eredmenyek/2026-08-24_lambda_omega_szetbontas.md`.

És egy második pontosítás, ami **erősíti** az álláspontot: az E/D/L
dekompozíciós scan (`-DDECOMP`) szerint a KKV-eredmény **nem a
technológiai kalibráció műterméke** — a technológia teljes kiegyenlítése
a küszöböt 3%-kal mozdítja el (`A23`). Ez a várható fő referee-kérdésre
adott válasz, és készen kell állnia.

Ez **nem gyengeség-beismerés**, hanem a modell és az empíria közötti
azonosítási határ korrekt kezelése. A küszöbforma legitim közlési forma —
van rá magyar DSGE-precedens (Szabó Bakos 2006, 4.7: a szerző explicit
kimondja, hogy nem küszöbértéket határoz meg, hanem elemzési technikát mutat).

⚠ **Amit soha ne csináljunk:** egy IV-ből kapott `Δberuházás / Δhozzáférés`
hányadost `ACCSCALE`-nak átnevezni. Az „indukált beruházási válasz egységnyi
indukált hozzáférésre" — a program teljes finanszírozási hatását viszi, nem
a hozzáférési csatorna strukturális rugalmasságát. Egy bíráló ezt azonnal
megtámadná, és joggal.

### Munkamódszer, ami bevált — tartsd meg

1. **Füstteszt push előtt**: `matlab -batch "cd('src/4_infra'); smoke_test"` —
   jelenleg **156 ellenőrzés**, köztük replikációs és regressziós őrök.
   ⚠ **2026-08-25 óta a PARAMÉTEREKRE is van őr** (`t54`), nem csak az
   állításokra és a táblákra. Egy külső paraméteraudit két olyan rést
   talált, amit egyik korábbi őr sem fogott volna el: **halott
   paraméterek** (értéket és forrást kapnak, de a `model` blokkban nem
   szerepelnek) és **alapértelmezés-konfliktusok** (a `.mod` olyan
   értéket futtat, amit a saját regiszterünk visszavont vagy megcáfolt).
   Ha egy állítást közlünk, tegyünk rá őrt.
2. **BK-teszt nem elég.** Egy elgépelt index mellett is lehet 18/18
   konvergencia. Kell **független verifikáció**: szimmetria-teszt
   (`-DSYM=1`), aggregációs azonosságok, nulla-sokk kontroll
   (`-DSCENARIO=4`), egymásba ágyazás. Lásd `src/modell/1_fo_vonal_jv/futtato/ellenorzes_3type.m`.
3. **Nagy átalakítás rövid életű branchen**, aznap vissza a main-re.
4. **Kalibrációs változtatás makró-kapcsolóval** (`-DTSCEN`, `-DACCSCALE`,
   `-DLAMSCALE`, `-DOMSCALE`, `-DCALIB`, `-DEPSCES`, `-DSYM`, `-DOPTEN`,
   `-DRHOACC`, `-DDECOMP`, `-DDECOMPW`), ne felülírással —
   így minden variáns futtatható és összevethető marad. Ha egy kapcsoló új
   alapértelmezést kapna, az **csapatdöntés**, nem kódolási lépés.
5. **Ha egy paraméter `1/(1−ρ)` alakban hat, scan kell rá, nem pontbecslés.**
   A `rho_acc` 0,85 → 0,9673 érzékenységi váltása a hosszú távú mechanikai szorzót 4,6×-re vitte;
   ilyen paraméternél egyetlen szám közlése félrevezető (`t49`).

### Hol tart a munka

- **Modellépítés: kész.** Innentől **horgonyzás** van hátra.
- **✅ 2026-08-16: az 1. prioritás lefutott** — 14 paraméter az
  Opten-panelből (`s15_opten_kalibracio` → `t46`; modellhatás:
  `stress_opten_v09` → `t47`–`t49b`). Makró-kapcsolóval kötve be:
  `-DOPTEN=0|1|2|3`, `-DRHOACC=<x>`; **az alapértelmezés `0` maradt**, mert
  az `om_j`/`shl_j` súlyokhoz még kell a KSH/Eurostat SBS mikrokör-bontás.
  Amit hozott: `phi_L` és `delta` **megerősítve**; a `lev_E = lev_D`
  kényszerített egyenlőség **megdőlt** (1,939 vs 1,719). A leíró
  cégstátusz-statisztikából képzett `rho_acc=0,9673` érzékenységi változat
  a KKV-küszöböt 36,5 → 22,3-ra viszi, de ez nem horgony és nem alsó korlát.
  Eredménydoc: `docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md`.
- **✅ 2026-08-16 után 2026-08-24: a korlátok-riport 1. és 2. teendője
  is lefutott.**
  - **1. — az `ACCSCALE` szétbontása** (`-DLAMSCALE` / `-DOMSCALE`;
    `sens_lam_om_v09.m` → `t52`–`t52e`, ábra `f28`). Amit hozott: a modell
    a két access-rugalmasságot **külön nem azonosítja**, csak a
    szorzatukat (`A22`), a küszöb pontos izo-szorzat görbe
    (`λ·ω = 500,0 ± 0,08%`), és az `F01` át lett fogalmazva erre.
    Doc: `docs/eredmenyek/2026-08-24_lambda_omega_szetbontas.md`.
  - **2. — E/D/L dekompozíció** (`-DDECOMP=0..4`, `-DDECOMPW`;
    `dekomp_edl_v09.m` → `t53`–`t53d`). Amit hozott: a KKV-eredmény
    **nem technológiai műtermék** — a technológia teljes kiegyenlítése a
    küszöböt 3%-kal mozdítja (22,36 → 22,95), csak a pénzügyi
    heterogenitással 22,62 (`A23`). A 10 közölt küszöbpont BK-érvényes;
    az `OPTEN=1, ACCSCALE=100` pont-rács ezzel szemben 0/45 terminális BK,
    ezért abból GDP-sáv vagy KKV-pozitivitás nem közölhető.
    Doc: `docs/eredmenyek/2026-08-24_edl_dekompozicio.md`.
  - **3. — a D kategória 20 tételének irodalmi átfésülése.** 3 zöld,
    16 sárga, 1 piros. Legfontosabb: `tbank_j`-re VAN irodalom, és
    **ellentmond a saját mérésünknek** (`F06`); a `psi_j` méret-sorrendje
    valószínűleg **fordítva van** (új kockázat); a SAFE magyar bontása a
    Bizottság éves köréből elérhető, nem a negyedéves euróövezetiből.
    Doc: `docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md`.
- **Teendőlista a csapatnak:** `docs/terv/kalibracio_teendok_csapatnak.md`
- **Teljes paramétertábla (91 db):** `docs/modszertan/kalibracio_tabla.md`
- **Részletes átadás:** `docs/archiv/ATADAS_2026-08-12.md`

---

## Repo-struktúra

- `src/` — Dynare `.mod` fájlok és scriptek. Minden kód ide. A szerkezetet a `src/README.md` írja le (`1_adat` / `2_empirikus` / `3_abrak` / `4_infra` / `modell` / `app`). **Új script
  MATLAB-ban készüljön** (a korai 01–05 adat-előkészítő/ábra scriptek
  Pythonban vannak — működnek, nem kell átírni őket).
- `data/raw/`, `data/processed/` — adat, **git-ignored**. A tartalom Drive-on van, lásd `data-index.md`.
- `output/figures/`, `output/tables/` — ábrák és eredménytáblák, **kódból generálva**.
- `docs/` — LaTeX, levezetések.
- `notes/` — almappánkénti rövid README-k.

## Fontos szabályok

1. **Adatot soha ne commitolj.** A `data/` tartalma Drive-ról jön. Ha adat kell,
   a `data-index.md` alapján töltsd le a megadott lokális útvonalra.
2. **Az `output/` reprodukálható legyen.** Ábrát/táblát ne kézzel rakj be — mindig a
   `src/` scriptből generáld. Ha új ábra kell, a scriptet módosítsd.
3. **Git-fegyelem (mindenki main-en van):**
   - Munka előtt mindig `git pull --rebase`.
   - Kicsi, gyakori commitok, beszédes üzenettel (magyarul is jó): pl.
     `becslés: SZOCHO sokk kalibráció`, ne `update`.
   - Push előtt futtasd le a modellt, hogy ne törjön a `main`.
   - Nagy átalakításhoz rövid életű branch, aznap visszamerge.
4. **Egy `.mod` fájlon ne dolgozz, ha más is piszkálja** — a koordináció Slacken megy.

## Connectorok

- **GitHub**: a lokális klónon `git`/`gh` parancsokkal dolgozz (nem MCP-n át).
- **Google Drive**: nyers/tisztított adat forrása, `data-index.md` szerint.
- **Notion**: döntésnapló és szakirodalmi tudásbázis. Modellezési döntés után
  (pl. paraméterválasztás, sokk-specifikáció) írd fel a Notion döntésnaplóba, ha kérem.

## Tipikus munkafolyamatok

- „Húzd le X adatot Drive-ról, futtasd a becslést, az eredménytáblát tedd az `output/tables`-be."
- „Regeneráld az IRF ábrákat a `src/[script]`-ből."
- „A most választott indexációs paraméter döntését írd fel a Notion döntésnaplóba."
