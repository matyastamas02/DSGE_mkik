# A végleges modell: Samu `v184`-e, és a kalibrációs környezete

2026-12-03 óta a végleges modell Samu `v184`-e (csapatdöntés). A bírálónak küldött technikai leírás ehhez egyezik. A leírás **nincs** a repóban.

```
0_vegleges_v184/
├── eredeti/                    Samu fájljai, VÁLTOZATLANUL (írásvédett; a füstteszt sha256-tal őrzi)
│   ├── jv_dsge_kozponti.mod    a központi eset makrók nélkül (112 egyenlet)
│   ├── jv_dsge_helyi.mod       a forrás a kapcsolókkal (-DTRADE=2 -DZDEC=1 -DRHOZ=0.9 -DZUIP=0.278 -DZEU=0.278)
│   └── ellenorzes/*.csv        Samu referenciakimenetei (kozponti_palyak, bontas, erzekenyseg, ...)
└── kalibracio/                 a munka itt folyik
    ├── parameterek.csv         AZ EGYETLEN FORRÁS: minden szabad paraméter, oszloponként egy kalibráció
    ├── jv_dsge_kalib.mod       az eredeti másolata: paraméterblokk → include, forgatókönyv → include
    ├── kalib_excel_import.m    a csapat közös Excel-jéből a javaslatok átvezetése a CSV-be
    ├── kalib_general.m         egy változat futtatható mappája (gen/<név>/) a CSV-ből
    ├── kalib_futtat.m          változatok futtatása: eredmények, BK-feltétel, ellenőrzések
    ├── kalib_ellenoriz.m       józansági ellenőrzések (nwb, súlyösszegek, GDP-azonosság, RF0, bérgörbe, ...)
    ├── kalib_valtozatok.m      egy oszlopból: a teljes oszlop és csoportonként külön
    ├── kalib_tabla.m, kalib_ertek.m   segédfüggvények
    ├── futtato_t75.m           a szabványfutás → output/tables/t75_kalib_v184.csv, t75b_kalib_ellenorzes.csv
    └── gen/                    generált változatok (git-ignored)
```

**Szabály: a `.mod` fájlokat nem írjuk át.**
- Az `eredeti/` érintetlen.
- A `jv_dsge_kalib.mod` modellblokkja betűre azonos az eredetivel; ezt a füstteszt őrzi (t75).
- Kalibrációt csak a `parameterek.csv`-ben változtatunk.
- Ha a modell szerkezete változik, az Samu új verziója lesz: az `eredeti/` cseréje, a sha256 frissítése és a munkapéldány újraépítése.

## A `parameterek.csv`

Pontosvesszővel tagolt, UTF-8. Excelben is megnyitható.

| oszlop | jelentés |
|---|---|
| `kod` | a paraméter neve a `.mod`-ban; a 9 kiegészítő skalár és a 7 forgatókönyv-bemenet saját nevet kapott (lent) |
| `tipus` | `param` (a modellben deklarált), `kieg` (eddig keményen beírt konstans a származtatott képletekben), `forgatokonyv` |
| `csoport` | a blokkonkénti futás egysége (pl. `tokeattetel`, `hiteles_tokearany`, `tokehanyad`, `fiskalis`) |
| `nev` | a paraméter neve a csapat Excel-jéből |
| `v184` | Samu értéke, ahogy a kódban áll (számkifejezés is lehet, hogy az eredeti bitre visszajöjjön) |
| `claude_2026_12_18`, `tomi`, `samu`, `evelin`, ... | javaslatok; **üres cella = marad a v184** |
| `elfogadott` | a csapat által elfogadott érték (üres = v184) |
| `megjegyzes` | rövid megjegyzés; a hosszú indoklás az Excel-kommentekben él |

A kiegészítő skalárok (az eredetiben számként álltak a képletekben):
- `zeta_atlag` 0,233: az átlagos tőkehányad, amely mindhárom típus tőkehányadát skálázza;
- `mux_arany` 2: a KKV és a nagyvállalat exportrugalmasságának aránya;
- `tau_euro` 0,03 és `theta_ker` 5: az euró kereskedelmi hatása és a kereskedelem költségrugalmassága;
- `ea_exp`, `ea_imp`, `ea_fin` (0,586 / 0,533 / 0,6): az euróövezet részesedése az exportban, a köztes és a végső importban;
- `felezes_H` 20: az adósságrés felezési ideje;
- `thx_fx` 0,968: a devizaadósság külföldi tulajdonú hányada.

A forgatókönyv-bemenetek:
- `sov12` −0,003, `sov16` −0,005: a szuverén felár eltérése a belépés előtt és tartósan;
- `hiteles` 0,45: a várt pálya hitelessége a Tanács döntése előtt;
- `t_bej` 1, `t_erm` 3, `t_tan` 11, `t_bel` 13: a bejelentés, az ERM II, a Tanács döntése és a belépés negyedéve.

## Munkafolyamat

```matlab
cd src/modell/0_vegleges_v184/kalibracio

% 1. a csapat Excel-jéből a javaslatok a CSV-be (az Excel nem kerül a repóba)
kalib_excel_import('<út>/DSGE_dec_18_parameterezes.xlsx')

% 2. egy oszlop: a teljes oszlop és csoportonként külön, ellenőrzésekkel
[T, E] = kalib_futtat('claude_2026_12_18');

% 3. tetszőleges változat (pl. érzékenység): oszlop + felülírás
s = struct('nev', 'erm_kesobb', 'oszlop', 'v184', 'felulir', {{'t_erm', 5; 't_tan', 13; 't_bel', 15}});
T = kalib_futtat(s);

% 4. a szabványfutás (regresszió + minden kitöltött oszlop) -> output/tables/t75*
futtato_t75
```

Változatonként a futás kb. 10–20 másodperc.

## Mit ad vissza a futtató

**Eredmények** (eltérés az euró nélküli pályától, %) az exportáló KKV-ra (E), a belpiaci KKV-ra (D), a nagyvállalatra (L), a GDP-re és a fogyasztásra (C), négy ablakban:

| oszlop | ablak |
|---|---|
| `_35` | a belépéstől számolt 3–5. év (v184-en a 21–32. negyedév) |
| `_1620s` | **Samu konvenciója**: a 61–80. negyedév, ami a belépés után a 13–17. év. A v13 is ezt használta, ezért ez az összevethető |
| `_1620` | a belépéstől számolt 16–20. év (v184-en a 73–92. negyedév) |
| `_tart` | a 400. negyedév |

**BK-feltétel** három rezsimben: forint, rögzített árfolyam és euró (`bk_forint`, `bk_fix`, `bk_euro`, `n_instabil`, `n_elore`). Ez a terminális lokális feltétel, nem a solver sikere.

**Ellenőrzések** (`t75b`), statusszal: `HIBA` = a kalibráció önellentmondó, `FIGY` = döntés kell.
- `nwb_j` ∈ (0,1); `lev_j` ≥ 1; `sb_j` ∈ [0,1]; a skálázott tőkehányadok és munkasúlyok 0 és 1 között;
- a súlyok összege 1; `sc + si + sg + sx − sm = 1`; `ka_ss` > 0;
- `nu_nf` a 0,26–0,33-as ICIO-sávban;
- $\Gamma_\pi \le \Gamma_{hx}$, és $\Gamma_{hx} = (1-\kappa)\,|sov_{16}|$; `sov12` a `sov16` 60%-a;
- **RF0**: ha az adósság, a devizaarány, az átlagkamat vagy az infláció változik, a `rho_n`, `rho_m`, `theta_f` viszont a v184-é marad → FIGY;
- **bérgörbe**: a `lam_w` a JV-becslés 20%-án belül van-e. A v184 maga is FIGY (3,6×), mert a `xi_w` a JV-ből jön, amely `fii` = 8 mellett készült, a v184 viszont `fii` = 2-vel fut.

## Ami ellenőrizve van (t75, füstteszt)

- az `eredeti/` két `.mod` fájlja változatlan (sha256);
- a munkapéldány modellblokkja betűre azonos az eredetivel;
- a munkapéldány a `v184` oszloppal 1,2e−15-ön belül az eredeti futás, az eredeti pedig 5e−14-en belül Samu `kozponti_palyak.csv`-je. (A kamat abban évesítve szerepel.)
- mind a 15 szabványváltozat megoldva, és mindhárom rezsimben BK-stabil (17/17);
- SZINT-őr a v184 központi számain és a Claude-javaslat fő számain (A39, F23).
