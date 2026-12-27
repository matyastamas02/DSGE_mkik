# Böngészőben futó modellfelület

`index.html`: önálló oldal a kamarának. Megnyitható fájlként is, nem kell hozzá MATLAB, Dynare vagy szerver. A csúszkák és a paramétermezők minden változtatására újraoldja a v184-es modellt (kb. 0,3 mp).

- **Egyenletek és képletek:** a `src/modell/0_vegleges_v184/kalibracio/jv_dsge_kalib.mod` szövege, a `<script id="motor">` elején. Ha a modell változik, a `MODELL`, a `SZARMAZTATOTT` és a `PARAM` blokkot cserélni kell.
- **Paraméterek:** v184 (`parameterek.csv`) és a szakmai kalibrációs javaslat (`kalibracio_szakmai/`, `claude/project-thread-airbgb` ág). A javaslat nem elfogadott; a javított importsúly-képlettel fut.
- **Kiegészítés a `jv_dsge_helyi.mod` kapcsolói szerint:** szochocsökkentés (`SZOCHO`), belépési árfolyam (`CONV`, `UFXT`).
- **Megoldó:** visszafelé haladó lineáris rekurzió 400 negyedévre, két információs szakasszal. A csatornák szerinti felbontás pontos, mert a modell lineáris. A Blanchard–Kahn-feltételt mindhárom rezsimben ellenőrzi.
- **Ellenőrzés:** `node src/app_web/ellenorzes.js` (Samu referenciatábláihoz méri; 1e-10, illetve 1e-8 tűrés).
- **A korlátokat** az oldal alja sorolja. A sokkokat és a válságot nem kezeli.

A régi, MATLAB-ot hívó Streamlit-felület (`src/app/`) egy korábbi modellhez készült.
