<!-- GENERÁLT FÁJL — NE SZERKESZD. Forrás: docs/regiszter/*.csv +
     output/tables/t00_orok.csv. Újragenerálás:
       matlab -batch "cd('src/4_infra'); smoke_test"
       python src/4_infra/13_allapotlap.py                                -->

# DSGE_mkik — állapotlap

*Generálva a füstteszt 2026-12-23 19:39-kor futott eredményéből · commit `9bd72b8` · ág `main`*

**Fő modell:** `src/modell/1_fo_vonal_jv/jv_dsge_v09_access.mod` (Jakab–Világi mag). A `kkv_dsge_*` a referencia-vonal.

**Őrök:** 229 rendben, 0 hiba.

✅ **Minden „áll” állításnak van őre, és minden őr fut.**

---

## Mit állítunk ma

### 🟢 Ami ÁLL — 37 db

*Ezekre lehet építeni a tanulmányban.*

**A01.** A −200 bp szuverén és −45 bp banki felár-konvergenciát feltételező euró-szcenárióban a terminálisan determinált OPTEN=0 ágon a modell tartós GDP-hatása +0,52% … +1,18% a három szcenárió × három transzmissziós változat mindegyikében (9/9) pozitív.

> bizonyíték: `t47` — — őr: ✅ `t47 ERVENYES SZINT: a terminalisan determinált GDP-sav 0.52% ... 1.18%`
> *2026-08-16 · ⚠ 2026-10-04 (F08): a sáv az omega_nw = 0,95-ön áll; BGG-konzisztens 0,9826 mellett +0,30…+0,68% (redukált) / +0,34…+0,83% (teljes nw). BK-KORREKCIÓ 2026-08-24: a korábbi +0,3%…+2,9%-os sáv BK-invalid OPTEN=1/2/3 sorokat is tartalmazott, ezért nem közölhető modell-eredményként. A perfect-foresight solver mind a 36 sort megoldja, de a terminális lokális BK-feltétel csak az OPTEN=0 ág 9 sorában teljesül. A −200 bp szcenárió maga továbbra is hivatkozás nélküli kalibrált kontrafaktuális, nem empirikusan azonosított euróhatás. ⚠ 2026-10-07 (F09): a sáv a nu_uni = 0,25-ös külső záráson is áll, amely empirikusan nem védhető (400 bp/pp); gyenge zárással a tartós sáv 3,21–5,67%, de az a fixpont évszázadok múlva áll be.*

**A02.** Az exportáló KKV hitelhozzáférése 13-szorosa a hazai KKV-énak (61,9% vs 4,8%).

> bizonyíték: `t37 (s14)` — — őr: ✅ `t37: az export-KKV hozzaferese 13x a hazaie (12.8x: 61.9% vs 4.8%)`
> *2026-08-12 · Saját mérés az Opten-panelből; a projekt egyik legerősebb saját ténye.*

**A03.** A nagyvállalati hitelhozzáférés 43,4% — ALACSONYABB, mint az export-KKV-ké.

> bizonyíték: `t37 (s14)` — — őr: ✅ `t37: a nagyvallalati hozzaferes ALACSONYABB az export-KKV-enal (43.5% < 61.9%)`
> *2026-08-12 · Cáfolja a "nagyvállalatnak mindig van hitele" narratívát; az omega_acc_L=0 feltevést gyengíti.*

**A04.** A magyar KKV-hitelpiac 2021–24-ben PROGRAMVEZÉRELT volt: a BUBOR 12,8 pontot mozgott, a hozzáférési arányok legfeljebb 2,2-t (a hazai KKV-nál mindössze 0,6-ot).

> bizonyíték: `t37 (s14)` — — őr: ✅ `t37 PROGRAMVEZERELTSEG: a BUBOR 12.8 pontot mozgott, a hozzaferes legfeljebb 2.2-et`
> *2026-08-12 · Ez a projekt legfontosabb azonosítási korlátja — ebből következik V03, V04 és részben V06. JAVÍTVA 2026-08-16: a korábbi doksiszöveg „kevesebb mint 2 pontot” mondott, a tényleges maximum 2,2 pp (export-KKV). Az állapotlap konzisztencia-ellenőrzése fogta el.*

**A05.** A hazai KKV hozzáférése MONOTON NŐTT a kamatcsúcs felé (4,5% → 5,1%).

> bizonyíték: `t37 (s14)` — — őr: ✅ `t37: a hazai KKV hozzaferese NOTT a kamatcsucs fele (4.5% -> 5.1%)`
> *2026-08-12 · A támogatott programok épp akkor bővültek, amikor a piaci kamat tetőzött.*

**A06.** Az ACCSCALE magyar 2021–24-es adatból NEM horgonyozható. (Negatív eredmény, de eredmény.)

> bizonyíték: `t36, t37` — — őr: ✅ `t45b: veges access-kuszob a JV-magon (ACCSCALE=36.3)`
> *2026-08-12 · Következmény: a szektorális állítás küszöbformában közlendő. Doksi: 2026-08-12_access_horgonyzas_eredmeny.md*

**A07.** A tőkeáttétel sorrendje lev_L > lev_E > lev_D (2,34 > 1,94 > 1,72), és a SORREND mérőfüggetlen.

> bizonyíték: `t50` — — őr: ✅ `t50: a tokeattetel-sorrend L > E > D (2.337 > 1.939 > 1.719)`
> *2026-08-16 · A SZINT mérőfüggő, ezért sávban közlendő: lev_E 1,68–1,94 · lev_D 1,58–1,72 · lev_L 1,81–2,34.*

**A08.** A lev_E = lev_D kényszerített egyenlőség NEM ÁLL: az exportáló KKV tőkeáttételesebb.

> bizonyíték: `t46, t50` — — őr: ✅ `t46: a lev_E = lev_D kenyszeritett egyenloseg NEM ALL (1.939 vs 1.719)`
> *2026-08-16 · A teendőlista 1. prioritásának nevesített részfeladata volt.*

**A09.** A negyedéves értékcsökkenési ráta 0,024–0,025 — két független forrás egyezik.

> bizonyíték: `t46; Christensen–Dib (2008) 1. tábla` — — őr: ✅ `t46: delta = 0.0242 megerositi az atvett 0.0250-et`
> *2026-08-16 · Opten-panel 0,0242; C&D 0,025. Az átvett modellérték helyes volt.*

**A10.** A nagyvállalati exportárbevétel-arány phi_L ≈ 0,365.

> bizonyíték: `t46` — — őr: ✅ `t46: phi_L = 0.3649 megerositi az atvett 0.365-ot`
> *2026-08-16 · Négy tizedesig egyezik az átvett értékkel — az valószínűleg már ebből a panelből származott.*

**A12.** A fő v09 modell perfect-foresight pályája 36/36 konfigurációban megoldódik, de a terminális lokális BK-feltétel csak 9/36 esetben teljesül: OPTEN=0 mellett 13 instabil gyök jut 13 előretekintő változóra, az OPTEN=1/2/3 ágakon 15 jut 13-ra.

> bizonyíték: `t47` — — őr: ✅ `t47 TERMINALIS BK: csak OPTEN=0 stabil; az OPTEN=1/2/3 agakon 15 instabil gyok jut 13 eloretekinto valtozora (9/36 stabil)`
> *2026-08-16 · BK-KORREKCIÓ 2026-08-24: a korábbi 36/36 állítás az oo_.deterministic_simulation.status perfect-foresight solver-státuszt tévesen BK-tesztként értelmezte. A magas-rho ágak terminálisan indetermináltak; pontbecsléseik nem interpretálhatók.*

**A13.** Az access-csatorna egzaktul beágyazott: ACCSCALE=0 mellett a v09 PONTOSAN a v08-at adja (eltérés 0,0e+00).

> bizonyíték: `t45b` — — őr: ✅ `t45b NESTING: ACCSCALE=0 == v08 (elteres 0.0e+00)`
> *2026-08-12 · Független verifikáció, nem BK-teszt.*

**A14.** A modell átment 18/18 független azonosság-ellenőrzésen (szimmetria 1e−16, aggregáció 1e−19, nulla-sokk pontosan 0, szegmens-kibocsátás → jószág-aggregáció 4,3e−19).

> bizonyíték: `t43` — — őr: ✅ `t43: mind a 18 fuggetlen ellenorzes atment`
> *2026-08-12 · Ezek olyan hibát fognak el (elgépelt index, felcserélt súly), amit a BK-teszt nem. BŐVÍTVE 2026-08-21, külső bírálat nyomán: a 18. ellenőrzés azt őrzi, hogy sum(om_j·y_j) = w_d·y_d + w_x·y_x. Ez azért kellett, mert a bíráló észrevette, hogy NINCS y = sum(om_j·y_j) azonosság a modellben. Nincs is, és NEM IS LEHET: a y_j bruttó kibocsátás importált köztes inputtal, a y kiadási oldali GDP. Ami viszont teljesül — a jószág-szintű aggregáció —, most tesztelt.*

**A15.** Az implicit_kamatrata oszlop TORZÍT minden olyan regresszióban, ahol a magyarázó változó együtt mozog a hitelállomány változásával.

> bizonyíték: `t50b` — — őr: ✅ `t50b: a chi elojele atfordul a nevezo javitasaval (A: -0.01167 -> C: +0.00857) - a negativ eredmeny mutermek volt`
> *2026-08-16 · Módszertani figyelmeztetés a panel egészére. A nevező év végi állomány, a számláló évközi kamat.*

**A16.** A magyar vállalati kamattranszmisszió pontbecslése MIND A NÉGY specifikációban magasabb a nagyvállalatnál, mint a KKV-nál — de a méret szerinti különbség statisztikailag NEM különböztethető meg nullától: mind a négy 95%-os konfidencia-intervallum tartalmazza a nullát (t = 1,17…1,85).

> bizonyíték: `t25, t25b` — — őr: ✅ `t25: mind a 4 becslesben a NAGYVALLALATI atgyuruzes a magasabb`
> *2026-08-16 · ÁTFOGALMAZVA 2026-08-21: a CI-k most számként is megvannak (t25b). Különbségek (L−S) és 95% CI: bankközi szint +0,071 [−0,004; +0,146]; állampapír szint +0,115 [−0,077; +0,307]; bankközi kumulált +0,353 [−0,120; +0,826]; állampapír kumulált +0,594 [−0,325; +1,512]. EZ A V03 VISSZAVONÁSÁNAK EMPIRIKUS ALAPJA: a t_S > t_L feltevés nemcsak nem azonosított — a pontbecslések következetesen az ELLENKEZŐ irányba mutatnak. LEÍRÓ regularitásként áll, strukturális pass-through paraméterként NEM. KORLÁTOK: az ECB MIR összeg-kategória a méret PROXYja; a szint-együtthatók 1 fölöttiek (közös trend); a se(d) korrelált hibák mellett konzervatív.*

**A17.** A kockázati besorolások közti nyers hitelhozzáférési szakadék nagyrészt ÖSSZETÉTEL-HATÁS: méretre, ágazatra, régióra és évre kiigazítva a 14,3 pontos rés (A 18,4% vs C 4,2%) 2,5 pontra zsugorodik (12,9% vs 10,4%).

> bizonyíték: `t10, t11` — — őr: ✅ `t11: a hozzaferesi res OSSZETETEL-HATAS (nyers 14.3 pp -> kiigazitott 2.5 pp)`
> *2026-08-16 · Vagyis nem a kockázati besorolás zárja ki a céget a hitelből, hanem a mérete és az ágazata. Ez a modell szempontjából lényeges: az access-margót MÉRET szerint kell specifikálni, nem kockázat szerint — ahogy a v09 teszi. A probit együtthatói (t10) ugyanezt mutatják: bes_C = -0,203 (t = -7,4).*

**A18.** A magyar KKV-hitelárazás 2021–24-ben LESZAKADT a piaci kamattól: a medián implicit ráta 2,3%-ról csak 4,5%-ra nőtt, miközben a BUBOR 1,5%-ról 14,3%-ra — és 2023-ban a ráták mindössze 18,7%-a volt piaci árazású.

> bizonyíték: `t12` — — őr: ✅ `t12 LESZAKADAS: 2023-ban a BUBOR 14.3%, a median KKV-rata csak 4.5% (2021: 2.3%)`
> *2026-08-16 · Ez a PROGRAMVEZÉRELTSÉG (A04) árazási megfelelője: az A04 a hozzáférésről szól, ez az árról. A kettő együtt magyarázza, miért nem azonosítható a 2021-24-es epizódból sem a chi (V04), sem az ACCSCALE (A06), sem a t_S/t_L (V03) — a piaci kamat varianciája nem ért el a KKV-hitelekig.*

**A19.** A piaci árazású alminta rátája a teljes minta 2,6–3,5-szerese (12,6–13,8% vs 3,7–4,9%), és ebben az almintában a kockázati besorolás szerinti sorrend ELTŰNIK: a legjobb besorolású cég (A: 12,92%) drágábban hitelez, mint a C (12,64%).

> bizonyíték: `t13` — — őr: ✅ `t13: a piaci alminta rataja a teljes minta tobbszorose (A: 3.5x, B: 3.1x, C: 2.6x)`
> *2026-08-16 · Következmény: a teljes mintában látszó „kockázati árazás” (A 3,68% < C 4,93%) NEM kockázati árazás, hanem PROGRAM-ÖSSZETÉTEL — a jobb besorolású cégek nagyobb arányban jutnak támogatott hitelhez. Óvatosan: a D osztály piaci almintája n=7, arra nem szabad hivatkozni.*

**A20.** A BENCHMARK-ALAPÚ IMPLICIT FINANSZÍROZÁSI ÁRAZÁSI RÉS a magyar KKV-hitelállományon 2023-ban 557 Mrd Ft (BUBOR-referenciával), illetve 665 Mrd Ft (BUBOR+200 bp) — az állomány 9,6%-a —, és a cégek 78,5%-a a BUBOR alatt volt árazva.

> bizonyíték: `t14` — — őr: ✅ `t14: 2023-ban az implicit tamogatasi ek 557 Mrd Ft (az allomany 9.6%-a), a cegek 78.5%-a alularazott`
> *2026-08-16 · ÁTNEVEZVE 2026-08-21, külső bírálat nyomán: a korábbi név („implicit támogatási ék”) TÚL ERŐS. A szám valójában állomány × (benchmark kamat − megfigyelt implicit kamat) alakú KONTRAFAKTUÁLIS RÉS. NEM azonos állami támogatással, fiskális kiadással, banki veszteséggel, vagy a kedvezményezettnél jelentkező transzfer jelenértékével — az ék egy részét a bankok és a fix kamatozású régi állomány (vintage) viselik. A név azért lényeges, mert a SZÁMOT a név kíséri a sajtóba: „600 milliárd állami támogatás” nem védhető a jelenlegi módszertannal. Ráadásul az implicit ráta maga is mérési konstrukció (lásd A15). Nagyságrendi viszonyítás: EU-25 állami támogatás 2004-ben a GDP ~0,6%-a; ez ~0,8%.*

**A21.** A nominális bérmerevség a magyar cégpanelen GYENGE 2023–24-ben: a cégek 10,1%-a nominálisan CSÖKKENTETTE az átlagbért és csak 2,8% fagyasztotta be, a medián béremelés 11,6% — és a csökkentés monoton csökken a mérettel (13,9% / 7,6% / 5,8%).

> bizonyíték: `t17` — — őr: ✅ `t17: a nominalis bercsokkentes MONOTON csokken a merettel (13.9% > 7.6% > 5.8%)`
> *2026-08-16 · KORLÁTOK: egyetlen év-pár (a létszám csak 2023-ra és 2024-re ismert); MAGAS INFLÁCIÓS környezet, ahol a lefelé-merevség kevésbé köt — tehát ez ALSÓ korlát a merevségre; az átlagbér (bérköltség/létszám) összetétel-hatást is visz. Nem cáfolja a JV becsült xi_w = 0,657-ét, de jelzi, hogy a magyar bérmerevség méretfüggő lehet.*

**A22.** A modell a hozzáférési csatorna két rugalmasságát (lambda_acc, omega_acc) KÜLÖN-KÜLÖN NEM AZONOSÍTJA — kizárólag a szorzatukon keresztül hatnak. Azonos szorzatú, nagyságrendileg különböző (λ, ω) párok számjegyre azonos eredményt adnak.

> bizonyíték: `t52c, t52e` — — őr: ✅ `t52e SZERKEZET: a modell CSAK a lambda*omega szorzatot azonositja a BK-ervenyes tartomanyban (max elteres 0.0e+00 pp)`
> *2026-08-24 · SZERKEZETI (nem empirikus) eredmény: a hosszú távú access-hatás −ω·λ/(1−ρ)·efp alakú. Mérve: a „csak λ” és a „csak ω” marginális metszet számjegyre azonos (t52c), és az azonos szorzatú párok eltérése numerikus nulla (t52e: 0 és 6,7e−16 pp). KÖVETKEZMÉNY A REGISZTERRE: a D kategória négy access-tétele valójában KÉT azonosítható objektum (λ_E·ω_E és λ_D·ω_D). Aki a négyet külön akarja horgonyozni, olyan adatot keres, ami a modellen keresztül nem létezik. Ez nem rontja az eredményt — javítja a közlést.*

**A23.** A BK-érvényes küszöb-összevetésben a KKV-eredmény nem a technológiai kalibráció műterméke: ha a három típus minden technológiai paraméterét (zeta_j, aa_j) azonosra állítjuk, a küszöb 22,36-ról 22,95-re mozdul (1,03×); csak a pénzügyi heterogenitást meghagyva 22,62 (1,01×).

> bizonyíték: `t53b` — — őr: ✅ `t53b FO ALLITAS: a KKV-eredmeny NEM technologiai mutermek (technologia azonos 1.03x, csak penzugyi 1.01x)`
> *2026-08-24 · BK-KORREKCIÓ 2026-08-24: a t53b mind a 10 közölt dekompozíciós küszöbpontja terminálisan BK-érvényes, ezért a küszöb-összevetés fennmarad. A korábbi ACCSCALE=100 pontállítás viszont visszavonandó: az OPTEN=1 t53c rács 45/45 PF-megoldása mellett 0/45 terminális BK, mindenütt 15/13; ezért az ottani GDP-sáv és KKV-pozitivitás nem interpretálható. Az A és C ág nem tiszta technológiai ellenpróba; a döntő összevetés továbbra is 0↔D és 0↔B. Az omega_acc_L=0 feltevést ez a scan nem semlegesíti.*

**A24.** A v10 külföldi kereslet/kamat csatornája (-DFOREIGN=1) technikailag helyes: FOREIGN=0 mellett bitre a v09; ystar = r_for = 0 mellett gépi pontossággal beágyazott; a kezdeti (uni=0) és a záró (uni=1) rezsimben is 13/13 BK-stabil; a monetáris egyenletek a rezsimváltás körül pontosan teljesülnek; a két új sajátérték pontosan rho_ystar és rho_rfor.

> bizonyíték: `t56` — — őr: ✅ `t56 v10: minden ellenorzes rendben, a FOREIGN ag technikailag helyes (31/31)`
> *2026-10-04 · TECHNIKAI (nem empirikus) eredmény: a bővítés helyes, de a rho_ystar/rho_rfor/eta_ystar horgonyzatlan, és a meglévő euró-szcenáriókban ystar = r_for = 0, tehát egyetlen közölt számot sem változtat. Futtatva: MATLAB R2026b + Dynare 6.5 (macOS arm64).*

**A25.** A KKV-küszöb (F01) a visszavont 3×-os chi-aszimmetria (V04, alapértelmezés-konfliktus K01) következménye. Szimmetrikus chi (0,02 / 0,04 / 0,06) mellett a KKV−L tartós kibocsátás-különbség hozzáférési csatorna nélkül (ACCSCALE = 0) is pozitív, tehát pozitív küszöb nincs; chi = 0,04 mellett +0,17 pp (OPTEN=0) és +0,07 pp (OPTEN=1). Az aszimmetrikus alapágban ugyanez −0,26 pp és −0,41 pp.

> bizonyíték: `t58, t58b` — — őr: ✅ `t58 FO ALLITAS: szimmetrikus chi mellett a KKV-L hozzaferesi csatorna nelkul is pozitiv es nincs kuszob`
> *2026-10-04 · ⚠ 2026-10-04 W0b (A26): az A25 a teljes nw-egyenlettel és omega_nw = 0,95 / 0,9728 / 0,9826 mellett is fennáll; a mechanizmus-leírás (fékező gyorsító) a hazai KKV-ra ACCSCALE=100 mellett NEM áll. Korábbi W0-levezetés (docs/terv/2026-10-04_v11_W0_nettovagyon_levezetes.md): a mechanizmus VALÓSZÍNŰLEG a redukált nw-egyenlet MŰTERMÉKE — az elhagyott vállalkozói jövedelem tag az omega_nw = 0,95 miatt nem kicsi, és visszatéve a hazai KKV tartós nettó vagyona előjelet vált (behelyettesítés, nem újraoldott modell). Az állítás a jelenlegi modellben áll, a státuszáról a W0b újramérése után dönt a csapat. ⚠ 2026-10-04, 1. v11-review (S1, S3): ez a JELENLEGI REDUKÁLT LOG-LINEÁRIS SPECIFIKÁCIÓ tulajdonsága; hogy a teljes nemlineáris BGG-modellnek is tulajdonsága-e, nem igazolt (v11-terv W0), és a „tartós” érték a log-lineáris rendszer permanens forcing melletti fixpontja. KONTRAINTUITÍV MECHANIZMUS a jelenlegi specifikációban: a tartós fixpontban a saját tőke a felárral arányos (nw = omega_nw·lev·efp/(1−omega_nw)), ezért tartós felárcsökkenésnél a saját tőke CSÖKKEN, a tőkeáttétel nő, és a chi·(q+k−nw) tag a felárcsökkenés egy részét visszaveszi. Hosszú távon tehát a gyorsító FÉKKÉNT hat, és a nagyobb chi a KKV-t bünteti. Kontrollként az aszimmetrikus ág bitre visszaadja a t48b-t. ⚠ A küszöbforma közlése (F01) ezért a K01 csapatdöntésétől függ. ⚠ Egy diagnosztikai dekompozíció szerint szimmetrikus chi és ACCSCALE = 0 mellett a maradék kis KKV-előny főként az aa_j (importintenzitás, átvett JV-érték, horgonyzatlan) heterogenitásából jön; ehhez még nincs őr, ezért nem állítás.*

**A27.** A friss, 2015–2024-es GDP-súlyokkal (sx = 0,829, sm = 0,796) a v09/v10 euró-rezsimének ACCSCALE = 100 mellett nincs stabil megoldása (15 instabil gyök / 13 előretekintő változó); a lebegő rezsim minden konfigurációban stabil. A két átlépő gyök a lassú, kb. 28 negyedéves ciklus komplex párja, amely a hazai KKV (D) beruházás–q–tőke–hozzáférés ciklusa: lebegő árfolyamnál |z| = 0,945 és a bstar részvétele 0,005, euróban |z| = 0,994 és a bstar részvétele 0,134. Friss súlyokkal a stabil tartomány ACCSCALE ≤ 80.

> bizonyíték: `t62b, t62d` — — őr: ✅ `t62d SZINT: a lassu modusz euroban |z|=0.994, bstar-reszvetel 0.134; lebegoben |z|=0.945, 0.005`
> *2026-10-07 · Diagnózis (módusz-részvételi tényezők): a v09 alapága is az egységkör közelében fut. Az sx hatástalan, az sm (küszöb 0,63–0,67) és a hazai kereslet összetétele számít; régi súlyokkal az ACCSCALE ≥ 120 is instabil. Futtató: sens_extclose_v11.m.*

**A28.** A gyenge, standard külső zárás (v11 -DEXTCLOSE=1/2: euróban is nu_b = 0,001, aznapi vagy előző időszaki bstar) helyreállítja a stabilitást: régi és friss súlyokkal a teljes ACCSCALE-rácson (0–150) mindkét rezsimben 13/13, a lassú ciklus gyöke legfeljebb 0,970; EXTCLOSE=0 mellett a v11 bitre a v09. A belépéskori kamatesés ekkor teljesen a szuverén felárból jön (−0,70 pp; a zárás része 0,04 pp alatt), szemben a v09 −2,46 pp-jával, amelyből −1,76 pp a zárás.

> bizonyíték: `t62b` — — őr: ✅ `t62b EXTCLOSE: a gyenge zaras helyreallitja a BK-t (max |z| 0.970), a belepeskori kamatesesbol a zaras resze v09-ben -1.76 pp`
> *2026-10-07 · Az előre rögzített technikai elfogadási feltételek (BK, |z| < 0,98, beágyazás) teljesülnek, a tartós eredmények viszont nem használhatók (F09); nem alapértelmezés. A jobb hozzáférés melletti tartós q_E így is negatív (−7,5%), ez a hozzáférési margó specifikációjának kérdése (ACCSPEC). Horizont: 400 negyedév.*

**A29.** A bejelentés után egy évvel a GDP a bázis alatt van: a 4. negyedévben −0,71% a v09 alapágon (EXTCLOSE=0), gyenge külső zárással −1,86% (régi súlyok, ACCSCALE = 100, 400 negyedéves horizont).

> bizonyíték: `t62` — — őr: ✅ `t62 SZINT: a bejelentes utan egy evvel a GDP a bazis alatt (-0.71% / -1.86%)`
> *2026-10-07 · KONTRAINTUITÍV: a dél-európai belépés előtti konvergencia keresletbővüléssel járt. A modellbeli ok: lebegő árfolyamnál a zsov·sov csak az UIP-ben szerepel, ezért a felárcsökkenés az árfolyamot erősíti, a hazai kamatot nem; a Taylor-szabály csak az inflációra reagál.*

**A30.** Ha a szuverén felár euróban nem a hazai kamatot, csak a vállalati forrásköltséget érinti (v11 -DSOVCSAT=1/2), a tartós külső pozíció-eltolódás eltűnik (bstar = 0), és a tartós fixpont nem függ a külső zárás rugalmasságától: EXTCLOSE=0 és 1 mellett azonos, a tartós GDP-hatás 0,82% (régi súlyok) és 1,26% (friss súlyok). A régi alakban (SOVCSAT=0) ugyanez 0,84% és 4,43% között szór a zárástól függően.

> bizonyíték: `t63b` — — őr: ✅ `t63b SOVCSAT: a tartos fixpont zarasfuggetlen, ha a szuveren felar euroban nem eri a hazai kamatot (0.82% / 1.26%)`
> *2026-10-07 · Az előre rögzített analitikus előrejelzés (bstar = zsov_eu·sov/nu = 0) teljesül. A háztartási kamatcsatorna a régi zárással is csak 0,014 pp-ot adott a tartós GDP-hez: a tartós hatás lényegében a vállalati felárakból jön. SOVCSAT=0 mellett a v11 bitre a v09. Futtató: sens_sovcsat_v11.m (400 negyedéves számítási horizont).*

**A31.** A bejelentés utáni visszaesést a lebegő árfolyamos UIP-ben szereplő szuverén felár okozza: ha a felár ott sem hat (SOVCSAT=2), a 4. negyedéves GDP-hatás −0,05% a SOVCSAT=1 melletti −0,96% helyett (gyenge zárás, régi súlyok, ACCSCALE = 100).

> bizonyíték: `t63b` — — őr: ✅ `t63b SZINT: a bejelentesi visszaeses az UIP-ben szereplo felarbol jon (-0.05% vs -0.96%)`
> *2026-10-07 · Az A29 mechanizmusa: a konvergencia-időszakban a felárcsökkenés csak az árfolyamot erősíti. Hogy a valóságban az árfolyam-kockázati prémium mennyiben szuverén felár, empirikus kérdés.*

**A32.** A fiskális blokk 1. lépése (-DFISCAL=1: államadósság, kamatkiadás, egyösszegű adó adósságszabállyal) a fő modellen (v12) is a hazai tulajdonú részen tiszta nyilvántartás: külföldi tulajdon nélkül (ϑ = 0) minden korábbi változó pályája bitre azonos, az aktív és a régi beállításon is. A tartós −2 százalékpontos állampapírhozam-csökkenés mellett az adósság tartósan az éves GDP 10,73%-ával csökken, az egyösszegű adó a GDP 2,15%-ával (ebből 1,50% a közvetlen kamatmegtakarítás, a többi a kisebb adósság kamata) — pontosan az analitikus érték. 20 év alatt az adósságcsökkenés 91%-a valósul meg. A blokk a stabilitást nem változtatja (13/13 mindkét rezsimben, 26/26 futás, a teljes ACCSCALE-rácson is).

> bizonyíték: `t73b, t73 (v12); t65b, t65 (v11)` — — őr: ✅ `t73b SZINT: a fiskalis blokk a v12-n is nyilvantartas a hazai reszen (adossag -10.73% eves GDP, ado -2.15%, BK 26/26)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en ugyanezek a számok jöttek ki (t65b, őr alatt). Futtatók: check_fiscal1_v12.m és check_fiscal1_v11.m (400 negyedéves horizont). Az alapértelmezés FISCAL=0 marad. A tartós adósságcsökkenés a szabály következménye (tls = phi_b·bg(−1), phi_b = 0,05): az adó csak az adósságra reagál, ezért a megtakarítás egy része adósságcsökkentésre megy; a nagysága phi_b-től függ: b̄·R·Δr/(phi_b − (R − 1)). A bbar_g = 2,96 (74% GDP) és az rgbar = 1,015 ellenőrizendő (ÁKK/Eurostat). Választott modellabsztrakció, nem empirikus tény: minden hazai állampapír-tulajdonos ricardói optimalizáló, és a felár mint kockázati kompenzáció elsőrendben nem hat a fogyasztásra (2026-10-26, a v3 review-ja). Kommunikáció (2026-11-01, a fiskális review után): modellzárási állítás (hazai tulajdon és ricardói egyösszegű adó mellett a kamatmegtakarítás transzfer), nem empirikus állítás arról, hogy a hazai kamatmegtakarításnak nincs hatása. A review a bstar-egyenletben nem talált jel- vagy időzítési hibát.*

**A33.** Hosszú átlagos lejárat mellett (RHOM = 0,95, kb. 5 év) a tartós érték változatlan, de a kamatmegtakarítás lassabban épül fel: a fő modellen (v12) az 5. évben a kamatkiadás a GDP −0,65%-ával változik (egynegyedéves adósságnál −1,57%). Az első évben a reál-kamatteher a GDP +0,49%-ával nő (egynegyedéves adósságnál −0,06%), mert a bejelentés utáni dezinfláció a régi, magasabb névleges kamatú állomány reálterhét emeli.

> bizonyíték: `t73b (v12); t65b (v11)` — — őr: ✅ `t73b SZINT: a v12-n a lejarati szerkezet lassitja a megtakaritast (5. ev -0.65% vs -1.57%, 1. ev +0.49% vs -0.06%)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en: 5. év −0,61% (egynegyedéves adósságnál −1,53%), 1. év +0,54% (−0,05%) (t65b, őr alatt). A kamatkiadás itt reál (rge(−1) − infl), negyedéves áramként, a GDP %-ában. Következmény: az első évek megtakarítását nem szabad a hosszú távú értékkel számolni (a review 4. pontja). A RHOM = 0,95 szemléltető; a valódi érték az átlagos hátralévő lejáratból (ÁKK).*

**A34.** A nyugdíjasblokk (-DPENS=1: harmadik háztartástípus a JV (76) szerint, fogyasztási kiadási súlyokkal 0,75 / 0,10 / 0,15; a bérképzésben a munkapiacon aktívak fogyasztása; a nyugdíjkiadás s_tr = om_p·sc = 0,0746) om_p = 0 mellett gépi pontossággal a modellt adja vissza, a fő modellen (v12) is. A súlyok JV-szerinti javítása önmagában alig változtat: a v12-n a GDP-hatás a 16–20. évben és tartósan is +0,01 pp, a tartós fogyasztás 0,00 pp (a nyugdíjasok teljes súlyát 0,22-re véve +0,02 pp). A nyugdíjasok kihagyása tehát az eredményeket érdemben nem torzította. Az aktív alapágon a teljes ACCSCALE-rácson stabil (40/40, T és P szabállyal, mindkét súlyváltozattal).

> bizonyíték: `t70b, t70 (v12); t66b, t66 (v11)` — — őr: ✅ `t70b SZINT: a v12-n a nyugdijasblokk sulyjavitasa onmagaban kicsi (GDP +0.01 pp, fogyasztas +0.00 pp), BK 40/40`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en: GDP +0,01 pp (tartósan +0,02 pp), tartós fogyasztás −0,01 pp (t66b, őr alatt). Futtatók: check_pens_v12.m és check_pens_v11.m (400 negyedéves horizont). Az alapértelmezés PENS=0 marad (csapatdöntés, döntési lista 5. pont). A beágyazás nem bitre azonos (a v12-n 2e−16), mert a cl új változóként lép be a bérképzésbe.*

**A35.** A konszolidációs kapcsoló (-DKONSZ=1, csak FISCAL=1 mellett: a kormányzati fogyasztás tartósan a GDP KONSZD százalékával csökken, a bejelentéstől 8 negyedév alatt felfutva, és nem költik vissza; -DSCENARIO=6: ugyanez euró nélkül) a fő modellen (v12) is tiszta bővítés: KONSZD = 0 mellett minden változó pályája bitre azonos, a nulla-sokk kontroll végig nulla, a kiadáscsökkentés pályája pontos (sg·g = −kons), és euró nélkül a tartós adósságváltozás pontosan az analitikus érték (KONSZD = 3: az éves GDP −21,43%-a). Az adószabály (PHIB) és a lejárat (RHOM) a reálváltozókat nem mozgatja, a hatás a megszorítás méretével lineáris. Mind a 13 futás BK-stabil mindkét rezsimben (13/13).

> bizonyíték: `t71b, t71 (v12); t67b, t67 (v11)` — — őr: ✅ `t71b SZINT: a konszolidacios kapcsolo a v12-n is tiszta bovites (beagyazas 0, adossag -21.43% eves GDP, BK 13/13)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en ugyanezek a technikai eredmények (t67b, őr alatt). Futtatók: check_konsz_v12.m és check_konsz_v11.m (400 negyedéves horizont). Samu kérése (2026-10-29): a hiányt az euró előtt 3% alá kell vinni, és az árstabilitás miatt óvatosan kell költeni. Az alapértelmezés KONSZ=0 marad. Az eszköz csak a kormányzati fogyasztás: az adó itt egyösszegű és csak a ricardói optimalizálókat terheli, ezért egy adóemelésnek torzító adó nélkül nem volna reálhatása. A futtató előre rögzített előjel-várakozása (K6) a v12-n teljesül: euró nélkül az 1. évben a GDP −0,08%-kal, az infláció az 1. és a 2. évben −0,035 és −0,027 pp-tel csökken (őr: t71b K6). A v11-en részben nem teljesült: az 1. évben a GDP +0,10%, a 2. évben az infláció +0,0003 pp (őr: t67b K6). A futtató a K6-ot eredetileg nem értékelte ki; 2026-11-01 óta őr rögzíti, hogy ne tűnhessen el némán.*

**A36.** A v12 (jv_dsge_v12.mod, 2026-11-07 óta a fő modell) a v11 tiszta bővítése három kapcsolóval: B-forma hitelhozzáférés (-DACCFORM=1: a hozzáférés tőkeköltség-ékként hat, efp = efpA − μ·acc, az omega_acc-tag kikerül a beruházási egyenletből), JV-exportegyenlet (-DEXPJV=1: az (1−hx) súly nélkül) és javított nettóvagyon-egyenlet (-DNWFIX=1: az adósság után a szuverén és a banki felár is levonódik, γ_nw = ω_nw·β). Mindhárom kikapcsolva minden pálya bitre azonos a v11-gyel; a B-forma μ = 0 mellett a valós változókban azonos a hozzáférés nélküli modellel (3e−16). A kód a külső reviewer v11-es tábláinak 184 számából 182-t a közölt kerekítéssel visszaad; a két eltérés (a hazai KKV-felár bontása a javított egyenlettel) a reviewer kerekített hozzáférés-értékéből jön (0,96 a 0,955 helyett). Mind a 24 futás BK-stabil (13/13 mindkét rezsimben).

> bizonyíték: `t68b, t68c, t68` — — őr: ✅ `t68b SZINT: a v12 tiszta bovites es visszaadja a reviewer szamait (nesting 0, reviewer 182/184, BK 24/24)`
> *2026-11-07 · Futtató: check_v12.m (400 negyedéves horizont). Forrás: külső reviewer, „A hitelhozzáférési csatorna: a B, C és B+C eredményei” (2026-11) és „Összetétel-alapú hozzáférés” (2026-10-28). A C- és a B+C-forma nincs a v12-ben (a reviewer szerint a C tartósan pontosan nulla). A v12 alapértelmezése MPT döntése (2026-11-07); a v11 változatlanul megmarad összevetésre.*

**A37.** A v13 (jv_dsge_v13.mod, 2026-11-12 óta a fő modell) a v12 tiszta bővítése: 13 új kapcsoló (SSKONZ, FISCK, NWKAM, SHLNORM, HHB=1|2, SZOCHO, SBAR, SIGW / NUB / EXPEL, DRULE, LEVKAM, SWAPED) és két előbeállítás (PRESET=1|2). A -DPRESET=0 -DSOVCSAT=1 -DKODJAV=0 kapcsolókkal (2026-11-16-ig ez volt az alap) minden pálya bitre azonos a v12-vel; a közös fiskális blokk külföldi tulajdon és likviditáskorlátos teher nélkül tiszta nyilvántartás (max |eltérés| 3e−17); a helyi Python-megoldó 27 referenciaszáma a tűréshatáron belül visszajön; a blokkok azonosságai (adósságegyenlet, konzisztens kalibráció, munkasúlyok, a hitelfelvevő háztartás korlátja, szocho-ék, célpályás szabály) gépi pontossággal teljesülnek; a két előbeállítás bitre azonos a kiírt kapcsolólistával. Mind a 74 futás BK-stabil mindkét rezsimben.

> bizonyíték: `t69b, t69c, t69` — — őr: ✅ `t69b SZINT: a v13 tiszta bovites (nesting 0, referencia 27/27, BK 74/74, PRESET 0)`
> *2026-11-12 · Futtató: check_v13.m (63 futás, K1–K15, 400 negyedéves horizont; Dynare 7.2, MATLAB R2026a; a Dynare 6.5-tel való futás kódszinten átnézve, futtatva nem). Munkanév: jv_dsge_v12k. A K13 a v12-n a 03_FABLE_JELENTES tőkeáttétel-számát (16–20. évi GDP 0,306) is visszaadja. Az alapértelmezés minden új kapcsolónál 0: a v13 alapból bitre a v12, a váltás csapatdöntés.*

**A38.** A háztartási kamatfelár kapcsolója (v12 -DHHSP=1: az optimalizáló háztartás Euler-egyenletében a kamat r + tsov_h·sov + tbank_h·bank, miközben a közös hazai kamat, a cégek és az állam kamata változatlan; -DNUB: a külső zárás rugalmassága) tiszta bővítés: kikapcsolva a t68b-ben rögzített v12-es értéket adja (2e−16), nulla átgyűrűzéssel bitre azonos, tartósan a háztartás reálkamata pontosan visszaáll, és a külföldi adósság pontosan az analitikus (tsov_h·sov + tbank_h·bank)/nu_b. Mind a 11 futás BK-stabil (13/13 mindkét rezsimben).

> bizonyíték: `t72b, t72` — — őr: ✅ `t72b SZINT: a haztartasi felar kapcsoloja tiszta bovites (alapag 2e-16, nulla atgyuruzes 0, analitikus adossag 0, BK 11/11)`
> *2026-11-11 · Futtató: check_hhsp_v12.m (400 negyedéves horizont). Az alapértelmezés HHSP=0 és NUB=0,001 marad (csapatdöntés). A -DNUB EXTCLOSE≥1 mellett mindkét rezsimben hat; 1 pp éves GDP-arányos külső adósság a kamatot nu_b·1600 bp-vel emeli.*

**A39.** A végleges modell (Samu v184, jv_dsge_kozponti.mod és jv_dsge_helyi.mod) változatlanul a repóban van (src/modell/0_vegleges_v184/eredeti, sha256-tal védve), mellette egy kalibrációs munkapéldány (kalibracio/jv_dsge_kalib.mod), amelynek modellblokkja betűre azonos az eredetivel, a paraméterei pedig a parameterek.csv-ből generált include-fájlból jönnek. A v184 oszloppal futtatva a munkapéldány pályái 1e-15-ön belül az eredeti futáséi, az eredeti futás pedig 5e-14-en belül visszaadja Samu kozponti_palyak.csv-jét; a központi eredmény (3–5. év / 61–80. negyedév): exportáló KKV 0,53/0,63, belpiaci KKV 0,81/0,71, nagyvállalat 0,40/0,37, GDP 0,62/0,75. Mindhárom rezsimben (forint, rögzített árfolyam, euró) BK-stabil, 17 instabil gyök / 17 előretekintő változó.

> bizonyíték: `t75` — — őr: ✅ `t75 REGRESSZIO: a munkapeldany a v184 oszloppal az eredeti futas (1.2e-15) es Samu palyatablaja (5.2e-14)`
> *2026-12-23 · A „16–20. év” Samu konvenciójában a 61–80. negyedév (a belépés után a 13–17. év); a belépéstől számolt 16–20. év (73–92. negyedév) a t75 _1620 oszlopaiban van. Az időzítés, a felárpálya és a hitelesség is a parameterek.csv-ből jön (forgatokonyv.inc).*

### 🟡 Ami FELTÉTELES — 24 db

*Csak a feltétellel együtt közölhető — küszöbformában, vagy az elfogadási feltétel kiírásával.*

**A26.** χ = 0,04 mellett a szimmetrikus-χ eredmény (A25) robusztus a nettóvagyon-egyenlet specifikációjára és a nettóvagyon-perzisztenciára: a v10 redukált és a BGG-azonosságból levezetett teljes egyenlettel (v11 -DNWSPEC=0/1), omega_nw = 0,95 / 0,9728 / 0,9826 mellett, mindkét OPTEN-ágon szimmetrikus χ mellett nincs KKV-küszöb (12/12), aszimmetrikus χ mellett van (12/12, 19,6–41,1 az ACCSCALE-skálán). Nem tesztelt: χ = 0,02 / 0,06, NWSPEC=2 más ω-val, a π a küszöbökön; az általános egyensúlyi lezárás nyitott.

> bizonyíték: `t61, t61g` — — őr: ✅ `t61g A25 ROBUSZTUS: chi=0.04 mellett NWSPEC=0/1 es harom omega_nw mellett nincs kuszob`
> *2026-10-04 · ⚠ 2026-10-04, 2a review (K6, A2): FELTÁRÓ / REVIEW-FÜGGŐ — a W0b-t a 2. review előtt futtattuk, és a NWSPEC=1 (C) tagja ad hoc (S1–S2). Elfogadási feltétel: a W0c lezárása (a (C) mikroalapja, GE-lezárás, mindkét rezsim BK-ja a rácsokon, Jacobi/lokalitás). A W0-levezetés gyanúja (a K-1 a redukált egyenlet műterméke) RÉSZBEN igazolódott: a teljes egyenlettel a hazai KKV tartós nettó vagyona ACCSCALE=100 mellett előjelet vált (−0,75% → +1,51%). Az A25 ettől függetlenül fennáll. A teljes egyenlet és rho_acc = 0,9673 (OPTEN=1) mellett nagy ACCSCALE-nél a tartós fixpont pólushoz ér (önerősítő hurok: kibocsátás → vállalkozói jövedelem → nettó vagyon → felár → hozzáférés → kibocsátás); ott a tartós érték nem értelmezhető, a küszöböket ez nem érinti.*

**F01.** A KKV-blokk SZEGMENS-KIBOCSÁTÁSA akkor előzi meg a nagyvállalatit, ha a hozzáférési csatorna két lépcsőjének SZORZATA meghalad egy küszöböt: (λ·ω)* = 500 az átvett kalibrációhoz viszonyított skálán, rho_acc = 0,9673 mellett (átvett rho_acc = 0,85 mellett 1337). A korábban közölt „ACCSCALE ≥ 22,3” ennek EGYETLEN pontja — az, ahol a két lépcsőt azonos arányban skáláztuk: √500 = 22,36.

> bizonyíték: `t48, t48b, t49, t51, t52b, t52d` — — őr: ✅ `t51 KONTUR: a kuszob MONOTON csokken a rho_acc-ban (47.8 -> 17.5)`
> *2026-08-16 · ⚠ 2026-10-04 (A25): a küszöb a visszavont chi-aszimmetriától (K01) függ; szimmetrikus chi mellett nincs pozitív küszöb. ÁTFOGALMAZVA 2026-08-24, a λ/ω szétbontás után (korlátok-riport 1. teendő). AMI VÁLTOZOTT: a 22,3 nem hibás, de nem is interpretálható volt, mert KÉT rugalmasság szorzatán ült, előre rögzített λ:ω arány mellett. A szétbontás (-DLAMSCALE / -DOMSCALE) azt is megmutatta, hogy a modell a két paramétert KÜLÖN NEM IS AZONOSÍTJA (lásd A22), tehát a szorzat az egyetlen értelmes küszöb-objektum. A nulla-kontúron a szorzat 28-szoros λ-tartományon 0,08%-on belül állandó (t52b). A régi számokhoz a kötést a t52d átló adja: 22,36 / 36,56 vs a t48b/t51 22,3 / 36,5. A rho_acc-függés VÁLTOZATLANUL áll (t51: 47,8 → 17,5). Mindkét tengely horgonyzatlan (A06, A11), ezért a kondicionálás mindig kiírandó. PONTOSÍTÁS: az összevetés SZEGMENS-KIBOCSÁTÁS (y_j = bruttó kibocsátás), NEM GDP-részesedés. ⚠ 2026-11-07: a v12 B-formájában a hozzáférés tőkeköltség-ékként hat, nem additív beruházási tagként; a (λ·ω)* küszöb ott nem értelmezett (F17).*

**F02.** Az export-KKV kibocsátásának ELŐJELE az eps_ces-en fordul, ~2,3-nál.

> bizonyíték: `t42` — — őr: ✅ `t42: az y_E ELOJELE eps_ces-fuggo (dokumentalt KORLAT, kuszobforma kell)`
> *2026-08-12 · Az aggregált GDP érzéketlen rá (0,008 pp sáv) — csak a szektorális eredményt viszi.*

**F03.** Az om_j / shl_j súlyok az Opten-panelből: 0,256/0,184/0,560 és 0,157/0,378/0,466.

> bizonyíték: `t46` — — őr: ✅ `t46: az om_j es az shl_j sulyok 1-re osszegzodnek`
> *2026-08-16 · ELFOGADÁSI FELTÉTEL: ezek a 10+ fős populáción BELÜLI részesedések. Teljes gazdaságra KSH/Eurostat SBS mikrokör-bontás kell (teendők 2.5). Addig -DOPTEN alapértelmezése 0.*

**F04.** A chi (BGG felár-rugalmasság) alsó korlátja a magyar panelen +0,002 negyedéves; az irodalmi érték 0,042–0,067.

> bizonyíték: `t50b; Christensen–Dib (2008) 2. tábla` — — *nincs őr*
> *2026-08-16 · A becslés erősen attenuált (mérési hiba, átlagos vs határráta, programvezéreltség). NEM cáfolja az irodalmi értéket — alulazonosított.*

**F05.** Az euró-hatás gyakorlatilag TELJES EGÉSZÉBEN a szuverén csatornán megy: a banki csatorna hozzájárulása az első negyedévben a teljes hatás 0,22%-a (−0,0005 pp a −0,252 pp-ból).

> bizonyíték: `t15` — — őr: ✅ `t15: a hatas gyakorlatilag teljesen a SZUVEREN csatornan megy (a banki resz 0.22%) — de a v03 ARCHIV modellen`
> *2026-08-16 · ELFOGADÁSI FELTÉTEL: ez a jv_dsge_v03 ARCHÍV modellen készült (kétszektoros, háromtípusos szerkezet nélkül, access-margó nélkül). A fő modellen (v09) ÚJRA KELL FUTTATNI, mielőtt közöljük — a v09-ben a banki csatorna az access-margón át is hat, tehát a súlya vélhetően nagyobb. Amíg ez nincs meg, csak a v03-ra vonatkozó megállapításként idézhető.*

**F06.** A méret szerinti kamattranszmissziós különbség iránya az euróövezeti irodalom és a magyar saját mérés között ELLENTÉTES: Horváth–Kotlebová–Širaňová (JFS 2018) szerint a transzmisszió csak a kisvállalati hitelekre teljes, a magyar panelen viszont a pontbecslés mind a négy specifikációban a nagyvállalatnál magasabb (A16).

> bizonyíték: `t25, t25b; Horváth–Kotlebová–Širaňová (2018), JFS 36, 12–21` — — őr: ✅ `t25b: mind a 4 CI TARTALMAZZA a nullat - a kulonbseg nem szignifikans`
> *2026-08-24 · A D-kategória irodalmi keresés (2026-08-24) találata. EZ NEM ÁLLÍTJA VISSZA a V03-at — megerősíti, hogy a TSCEN=3 (semleges) alapértelmezés volt a helyes döntés, és most már KÉT oldalról indokolható, nem csak adathiánnyal. A tanulmányban így írandó: „a méret szerinti transzmissziós különbség iránya az irodalom és a magyar adat között ellentétes, ezért a modell semleges transzmissziót használ, és a -DTSCEN=1|2 ágakon mindkét irányt megmutatja.” KORLÁT: az irodalmi eredmény euróövezeti panel, a mi mérésünk magyar és nem szignifikáns — egyik sem dönti el a kérdést.*

**F07.** Euróban egy EKB-kamatemelés a hazai kamatot becsapódáskor csak 0,69–0,73-szorosan emeli (25 bp negyedéves sokk a 13. és a 14. negyedévben, v10 FOREIGN=1).

> bizonyíték: `t56` — — őr: ✅ `t56 SZINT: az EKB-atgyuruzes euroban becsapodaskor (0.69 / 0.73)`
> *2026-10-04 · KONTRAINTUITÍV: valutaunióban 1:1-es átgyűrűzés volna várható. A különbséget a −nu_uni·bstar tag viszi: a kamatemelés még abban a negyedévben javítja a külkereskedelmi mérleget, a bstar nő, és ez a hazai kamatot lefelé húzza. A nu_uni = 0,25 a regiszter szerint technikai zárás, nem becsült paraméter, tehát az átgyűrűzés mértéke egy technikai paraméteren múlik. Elfogadási feltétel: a nu_uni horgonyzása vagy érzékenységi scan.*

**F08.** KONTRAINTUITÍV: az aggregált tartós GDP-hatás sávja (A01: +0,52% … +1,18%) a nettóvagyon-perzisztenciától (omega_nw = 0,95) függ, és magasabb perzisztenciánál KISEBB: a v10 redukált nettóvagyon-egyenletével, a BGG/Christensen–Dib túlélési rátának megfelelő omega_nw = 0,9826 mellett +0,30% … +0,68%; a 9 konfiguráció mindegyike pozitív és BK-érvényes marad.

> bizonyíték: `t61g` — — őr: ✅ `t61g SZINT: az A01 GDP-sav omega_nw-fuggo (0.95: 0.52..1.18; 0.9826: 0.30..0.68; teljes nw 0.9826: 0.34..0.83)`
> *2026-10-04 · ⚠ 2026-10-04, 2a review: ez a rész a (C) tag kérdésétől FÜGGETLEN (a redukált egyenletben nincs (C) tag). A kibővített BGG-lite egyenlettel (NWSPEC=1) +0,34% … +0,83% — FELTÁRÓ, mert a (C) tag ad hoc (S1–S2), és a mechanizmusban a gyengülő (C) csatorna is szerepelhet (K7). A regiszter az omega_nw = 0,95-öt korábban „BGG (1999) konvenció”-ként horgonyzottnak jelölte; ez nem a BGG-érték (a paraméter-regiszterben javítva). Mechanizmus: nagyobb omega_nw mellett a tartós fixpontban nagyobb az 1/(1−omega_nw) szorzó, a felárcsökkenés erősebben csökkenti a nettó vagyont, és a χ-fék erősebb. ELFOGADÁSI FELTÉTEL: az omega_nw horgonyzása vagy a GDP-sáv omega_nw-sávként való közlése.*

**F09.** A tartós GDP-hatást és a külső pozíciót a valutaunió külső zárásának rugalmassága (nu_uni) határozza meg; tartósan bstar = zsov·sov/nu_uni. Az alapág nu_uni = 0,25-je (évesítve 400 bp kamat 1 pp éves GDP-arányos nettó külföldi adósságra) mellett a tartós GDP-hatás 0,84%; 0,025 (40 bp/pp) mellett 0,97%; 0,001 (1,6 bp/pp) mellett 4,43%, az éves GDP 62,5%-ának megfelelő többlet külföldi adósság, +12,9% reálleértékelődés és −7,7% optimalizáló fogyasztás. Gyenge zárásnál a fixpont évszázadok alatt áll be, és a 20. negyedévben a GDP-hatás −0,14%.

> bizonyíték: `t62e` — — őr: ✅ `t62e SZINT: a tartos GDP-hatas a zaras rugalmassagan mulik (nu 0.25: 0.84%; 0.025: 0.97%; 0.001: 4.43%, adossag 62.5% GDP)`
> *2026-10-07 · KONTRAINTUITÍV: a rögzített β-jú reprezentatív háztartás miatt az euró tartós felárcsökkenése nem a hosszú távú reálkamatot, hanem a külső pozíciót mozgatja. A 0,25 empirikusan nem védhető (10 pp NIIP-romlás 40 pp kamatemelést jelentene); empirikusan horgonyzott, gyenge zárás mellett a tartós eredményt a külső eladósodás uralja. Megoldás nem paraméterhangolás, hanem zárási döntés (pl. véges horizontú háztartások, endogén diszkonttényező) és a közlés áthelyezése a 20–80 negyedéves távra. Friss súlyokkal a régi, aznapi zárás nu_uni ≤ 0,05 mellett stabil.*

**F10.** A javasolt v11-ágon (SOVCSAT=1, EXTCLOSE=1: euróban közös kamat, gyenge zárás) a modell régi és friss GDP-súlyokkal is a teljes ACCSCALE-rácson stabil mindkét rezsimben, és a GDP-hatás 20 éves távon (16–20. év átlaga) az alap-szcenárióban 0,73% (régi súlyok) és 1,04% (friss súlyok); a 3 szcenárió × 3 átgyűrűzés sávja 0,44–1,04% (régi) és 0,59–1,53% (friss). A KKV-küszöb az ACCSCALE-skálán 37,7 (tartós) / 44,0 (16–20. év) régi, 22,4 / 35,0 friss súlyokkal.

> bizonyíték: `t63b, t63c` — — őr: ✅ `t63b SZINT: a javasolt v11-agon a 20 eves GDP-hatas 0.73% / 1.04%, sav 0.44..1.04 / 0.59..1.53, KKV-kuszob 37.7/44.0, 22.4/35.0`
> *2026-10-07 · FELTÉTELES, mert (1) az, hogy a szuverén felár euróban nem éri a háztartási kamatot, modellezési döntés; (2) a hozzáférési margó specifikációja (ACCSPEC) nyitott, a tartós q_E így is negatív; (3) az 50%-os Opten-kalibráció még nincs a modellben; (4) a χ-aszimmetria (K01) és a lev-egyenlőség (K02) alapértéke változatlan. Nem alapértelmezés: csapatdöntés. Közlési horizont legfeljebb 20–30 év.*

**F11.** A v11 új alapértelmezésén (végleges paraméterek a parameterek_szamolasa.xlsx szerint + javasolt zárás: KALIB=1, EXTCLOSE=1, SOVCSAT=1) a modell mind a 9 szcenárió × átgyűrűzés kombinációban és a teljes ACCSCALE-rácson stabil mindkét rezsimben. A GDP-hatás 20 éves távon (16–20. év átlaga) az alap-szcenárióban 0,52%, a 9 kombináció sávja 0,26–0,86%; a tartós fixpont 0,52% (sáv 0,25–0,88%). A KKV-előny küszöb nélkül jelenik meg (szimmetrikus χ). A végleges paraméterekkel a régi zárás mellett nincs stabil megoldás (15/13).

> bizonyíték: `t64c` — — őr: ✅ `t64c SZINT: a vegleges v11-alapagon a 20 eves GDP-hatas 0.52%, sav 0.26..0.86, regi zarassal 15/13`
> *2026-10-07 · A v11 alapértelmezése 2026-10-07 óta (Tomi döntése); a v09/v10 és a régi eredmények a régi paraméterekkel változatlanok, a régi v11: -DKALIB=0 -DEXTCLOSE=0 -DSOVCSAT=0 -DHORIZON=120. FELTÉTELES: a zárás modellezési döntés (F10); a foglalkoztatási súlyok összege 1,071 (shl_D Samu, a másik kettő Tomi); az aa_j Opten-mérése fogalmilag nem tiszta importintenzitás. Futtató: check_kalib_v11.m (400 negyedéves számítási horizont). ⚠ 2026-11-07: a fő modell a v12 (F17); ez az állítás a v11 alapértelmezésére vonatkozik (A-forma, régi exportegyenlet, régi nettóvagyon-egyenlet).*

**F12.** Ha az államadósság egy része külföldi kézben van (ϑ = 0,4, csak szemléltetés), az euró tartós nemzetgazdasági fiskális nyeresége a GDP 0,68%-a évente (16–20. év átlaga 0,66%), nem a teljes 1,5–2,15%. A fő modellen (v12) a nyereség főként fogyasztásban jelenik meg (+1,74 százalékpont a 16–20. évben); a GDP-hatás kicsi (+0,09 pp), és az előjele a nyitottságtól és a zárástól függ: a régi súlyokkal és zárással a reálfelértékelődés miatt (transzferprobléma) −0,73 pp. A forintos szakaszban a bejelentési felértékelődés egyszeri veszteséget okoz (a legrosszabb negyedévben a negyedéves GDP 2,11%-a).

> bizonyíték: `t73b, t73 (v12); t65b, t65 (v11)` — — őr: ✅ `t73b SZINT: a v12-n a kulfoldi tulajdonu resz nyeresege 0.68% GDP/ev, fogyasztas +1.74 pp, GDP +0.09 pp (regi beallitason -0.73 pp)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en: nyereség 0,67%, fogyasztás +2,23 pp, GDP +0,15 pp, a régi beállításon −1,03 pp, forintos veszteség 2,40% (t65b, őr alatt). FELTÉTELES: a ϑ = 0,4 nem adat; a valódi arány az ÁKK/MNB-adatból jön, a nyereség ezzel arányos. A devizaadósság átértékelése nincs benne. Tartósan bstar = 0 (SOVCSAT=1), ezért a nyereség tartósan negatívabb kereskedelmi mérlegként (több import, kevesebb export) jelenik meg. A GDP nem jó mérőszáma ennek a csatornának: a transzfer a felhasználást növeli, nem feltétlenül a kibocsátást. A v11 régi beállításán a reálárfolyam −2,8%, az export −1,4% (aktív ágon −0,7 pp, −0,3 pp; v11-es diagnosztika). ⚠ 2026-10-26, első adatkeresés (brief 7a): a külföldi kézben lévő FORINTadósság a teljes adósság kb. 9%-a, a devizaadósság kb. 28%; a devizarésznél az euró csak a hitelkockázati felárat tünteti el. Hátraboríték-szám szerint a nemzetgazdasági nyereség nagyságrendileg 0,2–0,3% GDP/év, nem 0,67–0,68%. A pontos kezeléshez az adósságot forint- és devizarészre kell bontani (csapatdöntés). ⚠ 2026-10-26 (a v3 review-ja): az F12 számai egynegyedéves adóssággal (RHOM=0) készültek. A kódban a tulajdonosi zárás is az effektív kamatot használja; ρ_m = 0,94-gyel (a forintadósság 4,1 éves futamideje) a v11-en az első 3 évben nettó veszteség (−0,19% GDP), az 5. évben 0,31% a 0,61% helyett, a 16–20. évben 0,63% a 0,66% helyett; a tartós érték azonos (v11-es diagnosztikai futás, nincs őre). (2026-11-01, a fiskális review után): a 0,67% (v11) a review szerint belsőleg konzisztens, de csak érzékenységi példaként közölhető, központi becslésként nem. A 0,2–0,3%-os hátraboríték-tartomány a csomagból nem auditálható; ehhez a részletes ÁKK/MNB-adat és külön számítás kell.*

**F13.** Egy tartós, adóssággal és később egyösszegű adóval finanszírozott +20%-os reálnyugdíj-emelés (kb. 1,5% GDP, euró nélkül) a fő modellen (v12) az aggregált fogyasztást kissé növeli: tartósan +0,19%, a 16–20. évben +0,31% (a v11-en −0,20% és 0,00% volt). A nyugdíjasok többet, az optimalizálók tartósan 3,61%-kal kevesebbet fogyasztanak. A GDP tartósan +0,47% (16–20. év +0,48%), mert a szegényebb optimalizálók többet dolgoznak: foglalkoztatás +1,68%, reálbér −2,63%. A mostani adósságszabállyal az adósság tartósan az éves GDP 10,65%-ával nő.

> bizonyíték: `t70b (v12); t66b (v11)` — — őr: ✅ `t70b SZINT: a v12-n a nyugdijemeles az aggregalt fogyasztast kisse noveli (+0.19%), GDP +0.47%, foglalkoztatas +1.68%, realber -2.63%`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en: aggregált fogyasztás tartósan −0,20% (16–20. év 0,00%), optimalizálók −4,07%, GDP +0,31% (16–20. év +0,33%), foglalkoztatás +1,78%, reálbér −3,27% (t66b, őr alatt). FELTÉTELES: a GDP- és foglalkoztatási hatás az egyösszegű (nem torzító) finanszírozás és a modell erős vagyonhatásának következménye (sigma/(1−habit) ≈ 5,1 a bérigényben). Szja- vagy járulékfinanszírozással a munkakínálati hatás ellentétes lehet, ezért a GDP-előjelet és a foglalkoztatási számot nem szabad közölni. Az aggregált fogyasztás előjele a modellváltozaton is múlik: a v11-en csökkent, a v12-n nő. Ez megerősíti a 2026-11-01-i review-t: nem általános tétel, hanem a zárás (ricardói optimalizálók, egyösszegű adó, adósságszabály, külső zárás, a nyugdíjasok viselkedése) és a modell többi részének együttes eredménye; a finanszírozás adósság és későbbi egyösszegű adó (az adósság tartósan 10,65%-kal nő). Javítva 2026-11-01: a korábbi szöveg a fogyasztási eredményt robusztusnak nevezte.*

**F14.** Mechanikus P-szabályos szcenárió: ha a nyugdíjat az adósságpályához kötjük (az adó nem változik, a nyugdíj alkalmazkodik az adóssághoz), az euró-szcenárióban a reálnyugdíj tartósan +28,8%; a fő modellen (v12) az első évben −0,53% (a bejelentés utáni dezinfláció miatt), az 5. évben +7,64%, a 16–20. évben +25,94%. Az egyösszegű adócsökkentéshez (T szabály) képest a GDP a 16–20. évben +0,73 pp, a tartós aggregált fogyasztás +0,28 pp: a megtakarítás a hazai kötvénytulajdonosoktól (optimalizálók, −5,20 pp) a nyugdíjasokhoz kerül, az optimalizálók többet dolgoznak (+2,42 pp), a reálbér −3,78 pp. A v12-n a régi külső zárással (EXTCLOSE=0) is stabil (13/13).

> bizonyíték: `t70b, t70 (v12); t66b, t66 (v11)` — — őr: ✅ `t70b SZINT: a v12-n a megtakaritas nyugdijra (P szabaly) 28.8% realnyugdij, GDP +0.73 pp, realber -3.78 pp; regi zarassal 13/13`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08); a v11-en: 1. év −0,58%, 16–20. év +26,02%, GDP +0,48 pp, tartós fogyasztás −0,29 pp, optimalizálók −5,86 pp, foglalkoztatás +2,57 pp, reálbér −4,70 pp, és a régi zárással instabil volt (15/13) (t66b, őr alatt). A v11-es instabilitás diagnózisa (2026-10-26) a hozzáférési ciklus–bstar-hurok volt, mint az A27-ben; a v12 B-formájában nincs additív hozzáférési tag, és a régi zárással is stabil. NEM „euróból finanszírozott” nyugdíjemelés (2026-10-26, a v3 review-ja): ϑ = 0 mellett a megtakarítás a hazai kötvénytulajdonosoktól kerül a nyugdíjasokhoz. A fő futtatás a nyugdíjasok teljes fogyasztási súlyát 0,15-nek veszi (ω_p^tot = ω_p); a 0,20–0,25-ös teljes súly a nem nyugdíjból fedezett részt reálértéken állandónak veszi (OMPTOT). FELTÉTELES: (1) a +28,8% a mostani adósságszabályon és a teljes −200 bp-n áll; adósságstabil szabállyal kb. +20%, forint- és devizaadósság szétbontásával inkább +16–17% (döntési lista 1–2. pont). (2) A GDP- és bérhatás az egyösszegű finanszírozás és az erős vagyonhatás következménye, mint az F13-ban. (3) ϑ = 0: a nemzetgazdasági nyereség nincs benne. BELSŐ (2026-11-01, a fiskális review után): mechanikus szcenárió, belső érzékenységként marad, publikálható eredményként nem.*

**F15.** Ha az euró előtt a hiányt kiadáscsökkentéssel visszük 3% alá (a kormányzati fogyasztás tartósan a GDP 1,7 / 3,0 / 4,5%-ával csökken, a bejelentéstől 8 negyedév alatt), a fő modellen (v12) az euró és a megszorítás együttes GDP-hatása a 16–20. évben −0,08 / −0,43 / −0,84%. A megszorítás önmagában, euró nélkül −0,46 / −0,82 / −1,22%, így az euró feltételes hatása azonos fiskális pálya mellett (EK − K) mindhárom esetben 0,384–0,386 pp, alig tér el a megszorítás nélküli 0,387-től: a megszorítás gyakorlatilag ugyanannyiba kerül euróval és nélküle, mert a bejelentés utáni két évben, még lebegő árfolyam mellett fut le. A konvergencia-időszak visszaesése mélyebb (2. év, 3,0 pp-es eset: −1,11% a megszorítás nélküli −0,55% helyett). A magánfogyasztás nő (16–20. év, 3,0 pp: euróval +5,20%, euró nélkül +5,69%), a foglalkoztatás tartósan −2,90%.

> bizonyíték: `t71b, t71 (v12); t67b, t67 (v11)` — — őr: ✅ `t71b SZINT: a v12-n a megszoritassal az euro GDP-hatasa -0.08 / -0.43 / -0.84%, a megszoritas onmagaban -0.46 / -0.82 / -1.22%, az euro felteteles hatasa 0.384-0.386 pp (tartosan C+G -0.17, X -0.63, M +0.07 pp)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08). A v11-en: együttes +0,21 / −0,02 / −0,29%, önmagában −0,30 / −0,54 / −0,80%, az euró feltételes hatása 0,517–0,519 pp (t67b, őr alatt). A megszorítás GDP-költsége a v12-n kb. másfélszeres; a JV-exportegyenletben az export kb. kétszer olyan erősen reagál a relatív árra, és a csökkenés a nettó exporton jelenik meg (lásd (2)). NEM KÖZÖLHETŐ, BELSŐ DIAGNOSZTIKA (2026-11-01, a fiskális review után): a megszorítás saját GDP-költsége (K és EK), a pp-enkénti költség, a foglalkoztatás és a reálbér, amíg nincs torzító munkapiaci adóék, aa_j-érzékenység és nem teljes hitelességű futás. Feltételesen közölhető: az euró feltételes rezsimhatása (EK − K). FELTÉTELES: (1) A GDP-csökkenés a modell feltevéseiből jön: a kormányzati fogyasztásnak nincs haszna, az adó egyösszegű, és erős a vagyonhatás a munkakínálatban (sigma/(1−habit) ≈ 5,1). A háztartások a kisebb jövőbeli adóteher miatt gazdagabbak, többet fogyasztanak és kevesebbet dolgoznak. Szja- vagy járulékcsökkentésként visszaadva a GDP-hatás előjele más lehet. A fogyasztási számokat ezért nem szabad közölni. (2) A tartós GDP-csökkenés (3,0 pp, euró nélkül: −0,82%) számviteli hozzájárulása a v12-n: magánfogyasztás +2,83, kormányzati fogyasztás −3,00 (együtt −0,17), beruházás −0,09, export −0,63, import +0,07 pp; a nettó export tehát −0,56 pp. A reálárfolyam −0,73%-kal felértékelődik, az export −0,76%-kal csökken, az import is kissé (−0,09%). A v11-en a magánfogyasztás még több mint pótolta a kieső állami fogyasztást (C+G +0,17 pp), és az import nőtt (+0,38%); hogy a v12 három váltása közül melyik fordította meg, nem bontottuk szét. Ez elszámolás, nem kauzális bontás: hogy a visszaesés és a foglalkoztatási szám (−2,90%) mennyire múlik a munka kis költségsúlyán (aa_j ≈ 0,12–0,14, az Opten-mérése fogalmilag vitatott) és a rho_z-n, érzékenységi futás nélkül nem tudjuk. Javítva 2026-10-31: a korábbi szöveg szerint a GDP mechanikusan csökken, mert a g a GDP része; a v11-en ez nem volt igaz, a v12-n a C+G hozzájárulása már negatív, de a csökkenés nagyobb része a nettó exporté. (3) A megszorítás mérete a kiinduló hiányon múlik: 2025-ben 4,7% (KSH/Eurostat), 2026-ra a költségvetés felülvizsgálata után kb. 7,2–7,5% — ebből jön az 1,7 és a 4,5 pp. (4) Magyarország 2024 óta túlzotthiány-eljárásban van, a megszorítás euró nélkül is kell; ezért az EK − K különbség az euró feltételes rezsimhatása azonos fiskális pálya mellett, nem az együttes szám, és nem is a csatlakozási csomag teljes hatása. Ha euró nélkül lassabb volna a konszolidáció, a teljes hatáshoz a gyors eurós és a lassabb nem-eurós pálya különbsége kell (EK_gyors − K_lassú); ezt nem futtattuk (2026-11-01, a fiskális review után). (5) Az aktív v12-alapon (B-forma, JV-export, javított nettóvagyon-egyenlet), ACCSCALE = 100, ϑ = 0, PENS = 0.*

**F16.** A hiány és az infláció (3,0 pp-es megszorítás, fő modell, v12): 5 éves átlagos lejárattal (RHOM = 0,95) és lassabb adóvisszaadással (PHIB = 0,02) a modellbeli nominális hiány a 2. évben 2,57, a 3. évben 3,26 százalékponttal csökken. Ez hiányváltozás egy növekedés nélküli modellben, nem Maastricht-előrejelzés. A mostani adósságszabállyal (PHIB = 0,05) a csökkenés csak 2,44 / 2,86 pp, a 10. évre 1,62 pp-re olvad, mert a szabály a kisebb adósság után egyösszegű adócsökkentést ad. Az euró kamatmegtakarítása önmagában 0,22 / 0,42 pp. A megszorítás a modellben az 1–3. évi inflációt alig változtatja (−0,027 pp évesítve), az euró bejelentése −0,55 pp.

> bizonyíték: `t71b (v12); t67b (v11)` — — őr: ✅ `t71b SZINT: a v12-n a hiany es az inflacio (hiany a 2./3. evben -2.57 / -3.26 pp; inflacio -0.027 pp, az euroe -0.55 pp)`
> *2026-11-08 · Újrafuttatva a fő modellen (v12, 2026-11-08). A v11-en: 2,58 / 3,28 pp, régi szabállyal 2,45 / 2,88 pp és a 10. évre 1,65 pp, az euró kamatmegtakarítása 0,24 / 0,45 pp, a megszorítás inflációs hatása −0,004 pp, az euróé −0,60 pp (t67b, őr alatt). NEM KÖZÖLHETŐ (2026-11-01, a fiskális review után): a „3. évre 3% alá” állítás visszavonva; az inflációs következtetés („a megszorítás nem segít az árstabilitásnak”) csak belső diagnosztika. FELTÉTELES: (1) A hiány itt a nominális hiány változása (−pb + intexp + b̄·infl). A modellben nincs növekedés, ezért a tartósan kisebb adósság a hiányt hosszú távon nem csökkenti; a valóságban a nominális GDP-növekedés miatt igen, tehát a 10. év utáni számok alulbecsülik a csökkenést. Az 1–5. évre a két fogalom közel azonos. Nincs benne kiinduló ESA-hiányszint, nominális növekedési pálya, stock-flow korrekció és intézményi költségvetési bázis. A 3. évi csökkenés ráadásul közel mechanikus: a megszorítás mérete, plusz az euró kamatmegtakarítása (0,42 pp), mínusz az adóvisszaadás. Mivel a megszorítás méretét a kiinduló hiányból választottuk (kiinduló hiány − 3%), a „3% alá megy” a választásból következik, nem a modellből. Javítva 2026-11-01: a korábbi szöveg egy 6%-os kiinduló hiányból 2,72%-ot számolt a 3. évre. (2) Az adószabály és a lejárat csak a hiány- és adósságpályát érinti, a reálváltozókat nem (A35). A PHIB = 0,02 NEM azt jelenti, hogy nincs adócsökkentés: a szabály (tls = phi_b·bg(−1)) a csökkenő adósság után ugyanúgy adót csökkent, csak lassabban. Az adósságdinamika gyöke rgbar − PHIB = 0,995: technikailag stabil, de a végállapot gazdaságilag értelmetlen (adósság −225% GDP, tartósan kb. 18% GDP-nyi egyösszegű adócsökkentés). Ezért nem nevezhető óvatos fiskális pályának; ahhoz véges ideig tartó, hiány- vagy adósságcélos szabály kellene, explicit terminális adósságcéllal (nincs a modellben). Javítva 2026-11-01. (3) Az infláció alig mozdul, mert a határköltség is alig mozdul (1–3. év átlaga, E/D/L: −0,20 / −0,05 / −0,11%). A hazai termékekre jutó kereslet az 1. évben a v12-n is nő (+0,79%), a GDP viszont már csökken (−0,08%); a v11-en a ricardói háztartások előre futó fogyasztása miatt a GDP az 1. évben még nőtt (+0,10%). Kínálati oldalon a reálbér emelkedését a felértékelődés miatt olcsóbb import input ellensúlyozza, mert a munka súlya a nem-tőke inputban kicsi (aa_j ≈ 0,12–0,14). Az eredmény az aa_j-n és a teljes előrelátáson is múlik: a háztartások már az első negyedévben elhiszik a tartós jövőbeli adóteher-csökkenést. Nem bizonyítja, hogy egy valós kiadáscsökkentés nem volna dezinflációs; likviditáskorlátos háztartásokra eső adóval vagy transzfercsökkentéssel más lehet. Javítva 2026-10-31: a korábbi szöveg csak a keresleti oldalt írta le. (4) A 2. évben a csökkenés kisebb (2,57 pp), mert a megszorítás 8 negyedév alatt fut fel; a konvergenciajelentés időzítésétől függ, hogy ez elég-e.*

**F17.** A v12 alapértelmezésén (B-forma a mért μ-vel, JV-exportegyenlet, javított nettóvagyon-egyenlet; KALIB=1, EXTCLOSE=1, SOVCSAT=1) az euró GDP-hatása a 16–20. évben +0,39% (a 3 szcenárió × 3 átgyűrűzés sávja +0,23 … +0,56%), a konvergencia alatt (1–12. negyedév) −0,51%. A v11 alapértelmezése ugyanitt +0,52% volt. A hitelhozzáférési csatorna ebből csak +0,006 pp-et ad (tartósan +0,007): tartósan a hazai KKV-k kibocsátása +0,029 pp-tel nő, a nagyvállalatoké −0,013 pp-tel csökken, az exportáló KKV-ké gyakorlatilag nem változik, a KKV–nagyvállalat különbség a 16–20. évben +0,036 pp. A váltások külön: a javított nettóvagyon-egyenlet a tartós GDP-hatást +0,17 pp-tel emeli, és a hazai KKV-k felárcsökkenését 9,5 bp-vel mélyíti; a JV-exportegyenlet a konvergencia-visszaesést 0,28 pp-tel mélyíti; a v11 A-formája ugyanezen a v12-alapon a hozzáférési csatornát tartósan +0,63 pp-re nagyítaná.

> bizonyíték: `t68b, t68` — — őr: ✅ `t68b SZINT: a v12 euro-hatasa es a hozzaferesi csatorna (GDP 16-20. ev +0.39%, sav +0.23...+0.56%; a csatorna +0.006 pp, KKV-L +0.036 pp)`
> *2026-11-07 · FELTÉTELES: (1) A μ_j (E 0,0051, D 0,0116) a reviewer Opten-mérése (t163k: mediánok különbsége, ágazati szűrés nélkül); nálunk nincs reprodukálva, a hitel nélküli cégek egy része nem korlátos, csak nincs szüksége hitelre. A λ (2,0 / 2,5) és a ρ_acc (0,85) továbbra is horgonyzatlan; a B-forma hosszú távú hatása 1/(1−ρ_acc)-vel arányos. (2) A javított nettóvagyon-egyenlet fogalmi javítás: a szuverén és a banki felár a bank forrásköltsége, nem a vállalkozó jövedelme. A nettóvagyon-fék a hozzáférési ék nagy részét (a reviewer szerint kb. 70%-át) visszaveszi; ez BGG-logika, de vitatható, hogy a hitelkorlátos cégek belső forrásköltségére is áll-e. (3) A KKV-küszöb (F01, A22) az A-forma skálájára vonatkozik; a v12-ben nem értelmezett. (4) A fiskális blokk (FISCAL, PENS, KONSZ) a v12-ben is kapcsolóként megvan; a fiskális eredmények (A32–A35, F12–F16) 2026-11-08 óta a v12-n vannak (t73, t70–t71). ⚠ 2026-11-12: a fő modell a v13 (A37, F18); ez az állítás a v12 alapértelmezésére vonatkozik (a v13 alapból bitre ugyanez).*

**F18.** A v13 központi, Fable-konform jelöltjén (-DPRESET=2: konzisztens kalibráció, közös fiskális blokk mért felárbontással, LEVKAM, célpályás adósságszabály, SBAR, nu 0,0025) az euró hatása a 16–20. évben (eltérés az euró nélküli pályától) GDP 0,09%, GNI 0,38%, fogyasztás 0,69%, belpiaci KKV 0,51%, nagyvállalat 0,18%, exportáló KKV −0,00%. Összevetésként a régi alakokkal (-DPRESET=1: NWKAM, régi adósságszabály, SBAR nélkül, nu 0,001; 2026-11-16-ig „központi” néven) GDP 0,38%, GNI 0,69%, fogyasztás 0,69%, belpiaci KKV 0,89%, nagyvállalat 0,24%, exportáló KKV 0,03%. A v12 alapján ugyanez GDP 0,39%, fogyasztás −0,48%. A GNI nagyobb a GDP-nél, a tartós fogyasztás pozitív (0,72%, régi alakokkal 0,82%, a v12-ben −0,51%). Mindkét változatban a belpiaci KKV kibocsátása nő a legjobban, utána a nagyvállalaté, az exportáló KKV-é nulla körül marad; ez a sorrend FELTÉTEL, nem eredmény (lásd megjegyzés). A központi jelöltön az európai vagyonhatással (SIGW 0,6) a GDP 0,28%, szochós visszaadással 0,45%.

> bizonyíték: `t69f, t69b` — — őr: ✅ `t69f SZINT: a v13 jeloltjei (16-20. ev GDP: kozponti +0.38%, javitott +0.09%; belpiaci KKV +0.89% / +0.51%)`
> *2026-11-12 · FELTÉTELES: a szintek feltevésfüggők, pontszámként nem közölhetők, csak sávként (a GDP 16–20. évi hatása a vizsgált változatokban 0,01–0,45%, a belpiaci KKV-é 0,43–1,02%). Nagyság szerint: (1) SBAR: a hitel nélküli cégek forrásköltsége a feltevés szerint nem követi a felárat; nélküle a belpiaci KKV 0,86%. (2) A vagyonhatás (SIGW) magyar becslés nélkül, lottós becslésekből leképezve (Golosov és tsai 2024; Cesarini és tsai 2017); a modell a σ-t csak a bérgörbében téríti el. (3) Az exportrugalmasság nem mért (irodalmi sáv 0,53–3). (4) A felárbontás egynapi pillanatkép (2026-11-11; ÁKK, Cbonds, Eurostat): hitelkockázati rész 0,38, csak sávként közölhető (0,28–0,56; januárban 0,56), forint–euró rés évi 124 bp, ebből 50 bp inflációs (a két jegybanki cél különbsége). (5) A NWKAM (csak az összevetésben) a 03_FABLE_JELENTES szerint nem következetes, a LEVKAM a helyes forma; a 0,52-es arány feltevésen áll (a szállítói tartozás az árban hordozza a felárat); LEVKAM mellett a chi nincs újrakalibrálva. (6) A háztartási hitel paraméterei becslés nélküliek; a HHB=2 többlete évtizedes átmenet, a végállapotot nem változtatja. (7) Nyitott, hogy az Opten-alapú tőke- és munkahányad melyik költségtételekből áll (ez dönti el az SSKONZ jogosságát). (8a) A KKV-sorrend feltétel: az exportálók euróhaszna (tranzakciós költség, árfolyamkockázat, kereskedelembővülés) nincs a modellben, a különbség a keresleti oldalból (reálárfolyam) jön; a szektorális különbséget a 03_FABLE_JELENTES szerint számviteli szatellittel kell alátámasztani. (8) A modell az egész GDP-t vállalati termelésként kezeli, és minden beruházás a vállalati felárra reagál: a GDP-százalék felfelé torzít, a típusonkénti kibocsátás értelmezhetőbb. (9) A GNI közelítés: GDP + (1/β − 1)·bstar(−1) − a külföldieknek fizetett államadósság-kamat. A KKV-sorrend 213 futás × időablakból 211-ben teljesült; a két kivétel a v12 eredeti kalibrációján van. Kísérlet (SWAPED: a két KKV-típus pénzügyi paramétereinek cseréje): a régi alakokkal a típusok eredménye legfeljebb 0,03 pp-tel mozdul; a központi jelöltön, ahol a csere a hiteles tőkearányt is felcseréli, a 16–20. évben a belpiaci KKV 0,51 helyett 0,68%, az exportáló KKV −0,00 helyett −0,12%. A sorrend a cserével sem változik: a különbséget főként a keresleti oldal (exportarány, reálárfolyam) adja.*

**F19.** Ha az euró felárcsökkenése a háztartásokat is eléri (v12 -DHHSP=1, a vállalati semleges átgyűrűzéssel: a szuverén felár 0,175, a banki 0,45 része, tartósan összesen 55 bp), a háztartások külföldi hitelből előre hozzák a fogyasztásukat: az első 10 évben a fogyasztás +0,86 … +2,19% (a csatorna nélkül −0,62 … −0,70%), és a külföldi adósság a 20. évre az éves GDP 3,1–17,3%-ával nő, a külső zárás rugalmasságától függően (1 pp adósságra 16 … 1,6 bp kamatfelár). A 16–20. évben a fogyasztás +0,04 … +0,29%, a GDP-hatás viszont gyakorlatilag eltűnik (−0,12 … +0,08% a csatorna nélküli +0,39% helyett), tartósan pedig negatív (−0,18 … −0,41%). Az ok: tartósan a háztartás reálkamatának vissza kell állnia, ezért a közös hazai kamat pontosan a háztartási felárcsökkenéssel, 55 bp-vel nő, és a hazai KKV-k teljes forrásköltsége tartósan −27,4 bp helyett +0,2 … +9,6 bp-vel változik. A középső, 4 bp/pp-es zárással (nu_b = 0,0025) a fogyasztás az első 10 évben +1,50%, a GDP a 16–20. évben −0,04%, az adósság a 20. évre −9,8%; fél átgyűrűzéssel a GDP +0,18%, teljessel −1,49%.

> bizonyíték: `t72b, t72` — — őr: ✅ `t72b SZINT: a haztartasi felar es a kulso zaras (fogyasztas az 1-10. evben +0.86 ... +2.19%, GDP a 16-20. evben -0.12 ... +0.08%, a hazai kamat tartosan +55.25 bp)`
> *2026-11-11 · FELTÉTELES: (1) Az átgyűrűzés (tsov_h, tbank_h) közelítés, a vállalati semleges értékkel azonos; MNB-kamatstatisztikából (lakás- és személyi hitelek kamata az állampapírhozamhoz képest) horgonyozandó. Az eredmény erősen függ tőle: fél átgyűrűzéssel a GDP +0,18%, teljessel −1,49% a 16–20. évben. (2) A külső zárás rugalmassága (nu_b) nincs horgonyozva; az adósság kamathatására vonatkozó empirikus becslések nagyságrendileg néhány bp-t adnak 1 pp adósságra, ez 0,002–0,005-nek felel meg. (3) A tartós GDP-veszteség a reprezentatív háztartású kis nyitott gazdaság zárásának következménye: tartósan a háztartás reálkamata a diszkontrátához kötött, ezért egy tartósan kisebb háztartási felárat a külső adósság felára pontosan ellensúlyoz, és ez a közös kamaton át a cégeket is terheli. Hogy a valóságban a háztartási eladósodás mennyire emeli a vállalati forrásköltséget, a modell nem mondja meg; háztartás-specifikus adósságfelárral (a felár csak a háztartási kamatot emeli) a cégek kamata változatlan maradna. (4) Az alapértelmezés HHSP=0 marad (csapatdöntés). (5) Előzmény: a SOVCSAT=0-s rács (2026-11-11, próbafutás, nincs a regiszterben) a felárat a közös kamatba tette, így a cégeket és az államot is érintette; ott a 16–20. évi fogyasztás minden zárással negatív volt.*

**F20.** A v13 alapértelmezése 2026-11-16 óta (csapatdöntés): a központi, Fable-konform jelölt (PRESET=2), SOVCSAT=2 (a szuverén felár csak a vállalati felárban, a rezsimek között következetesen) és a kódjavítások (KODJAV=1: a saját tőke biztonságos hozama a nettóvagyon-egyenletben, gam_nwx = omega_nw, a pi_L sokkja eps_md). Ezen az euró hatása a 16–20. évben GDP 0,17%, GNI 0,42%, fogyasztás 0,50%, belpiaci KKV 0,45%, nagyvállalat 0,19%, exportáló KKV 0,06%; tartósan GDP 0,09%, fogyasztás 0,72%. A SOVCSAT=2 csak az átmenetet változtatja (SOVCSAT=1-gyel a 16–20. évi GDP 0,10%, a végállapot azonos); a kódjavítások a 16–20. évi GDP-t +0,02 pp-tel, a végállapotot +0,002 pp-tel mozdítják. A kapcsoló nélküli v13 bitre azonos a -DPRESET=2 -DSOVCSAT=2 -DKODJAV=1 futással. Dynare 6.5-ön a K1–K15 mind teljesül, a jelöltek számai Samu 7.2-es futásával egyeznek.

> bizonyíték: `t69f` — — őr: ✅ `t69f SZINT: a v13 uj alapertelmezese (16-20. ev GDP +0.17%, GNI +0.42%, fogyasztas +0.50%; SOVCSAT=1-gyel GDP +0.10%, KODJAV nelkul +0.15%)`
> *2026-11-16 · FELTÉTELES: ugyanazok a feltevések, mint az F18 központi jelöltjénél (SBAR, SIGW, exportrugalmasság, a felárbontás sávja 0,28–0,56, a LEVKAM melletti chi nincs újrakalibrálva). Az előre rögzített K16b elvárás (a KODJAV < 0,02 pp-tel mozdítja a 16–20. évi GDP-t) nem teljesült: 0,022 pp; a Fable-becslés (~0,001) a SOVCSAT=1 ágra vonatkozott. A KKV-sorrend feltétel, nem eredmény (F18 8a).*

**F21.** Ha a felárra csak az üzleti (S11) beruházás reagál, és a nem üzleti tőke (lakás, állami) rögzített termelési tényező (v13 -DBIZBER=1, M2; az üzleti arány a teljes beruházásban 0,582, Eurostat S11 P.51g, HU 2017–2025 átlag, sáv 0,540–0,612), az euró hatása a 16–20. évben GDP −0,05%, GNI 0,21%, fogyasztás 0,57%, belpiaci KKV 0,27%, nagyvállalat 0,11%, exportáló KKV −0,02%; tartósan GDP −0,12%, fogyasztás 0,73%. A v13 alapján (BIZBER=0) ugyanez GDP 0,17%, fogyasztás 0,50%. Ha a nem üzleti beruházás 42%-a a fogyasztást követi (-DNBC=0.42), GDP −0,04%. A 2026-11-16-i Fable-válasz száma (SIB 0,5506: GDP −0,067, tartósan −0,137) 0,0002-n belül visszajön.

> bizonyíték: `t69f` — — őr: ✅ `t69f SZINT: uzleti beruhazas BIZBER=1 (16-20. ev GDP -0.05%, GNI +0.21%, fogyasztas +0.57%; tartos GDP -0.12%)`
> *2026-11-18 · FELTÉTELES: a BIZBER még nem az alap (csapatdöntés). Mechanizmus (Fable): a kamatmegtakarítás jövedelmi hatása csökkenti a munkakínálatot és felértékeli a reálárfolyamot, a kisebb, csak üzleti tőkemélyítés ezt már nem ellensúlyozza; ezért a GDP előjele a vagyonhatás erősségén (SIGW) is múlik. A tőkehozam a kapcsolóval nem változik (zb·G·δ/(SIB·si) = zeta·G·δ/si). Az egyéb feltevések az F20-éi.*

**F22.** A felár tőkeáttétel-rugalmassága a BGG-szerződésből (csődköltség 0,12, éves felár 2%, a hiteles cégek tőkeáttétele 1,52 / 1,73 / 1,88): chi = 0,050 / 0,045 / 0,042 (E / D / L); 3%-os felárral 0,064 / 0,057 / 0,053. A számítás a BGG-alapértéken (tőkeáttétel 2, felár 2%) 0,0405-öt ad. A v13 alapján ezzel (-DCHIBGG=1) az euró hatása a 16–20. évben GDP 0,16% (a mostani 0,04-es chi mellett 0,17%), fogyasztás 0,50%, belpiaci KKV 0,43%, exportáló KKV 0,03%; 3%-os felárral GDP 0,13%; az üzleti beruházással együtt (BIZBER) GDP −0,06%.

> bizonyíték: `t74, t69f` — — őr: ✅ `t69f SZINT: chi a BGG-szerzodesbol CHIBGG=1 (16-20. ev GDP +0.16%, 3%-os felarral +0.13%, BIZBER-rel -0.06%)`
> *2026-11-18 · FELTÉTELES: a hiteles cégek tőkeáttétele közelítés (a sajáttőke-arány helyett az SBAR-arány), az állandósult felár (2%, sáv 3%) és a csődráta Opten-mérése még hiányzik. A chi a mostani alap 0,04-es értékének közelében van, ezért a fő eredményeket kevéssé mozdítja; a CHIBGG még nem az alap (csapatdöntés). Forrás: Fable-válasz M1 (2026-11-16); BGG (1999).*

**F23.** A paraméter-Excel 2026-12-18-i „Claude” oszlopa (28 érdemi eltérés a v184-től; a kerekített átvételeket az import kiszűri) a v184-en: az euró hatása a 61–80. negyedévben exportáló KKV 0,45%, belpiaci KKV 1,20%, nagyvállalat 0,06%, GDP 0,66% (v184: 0,63 / 0,71 / 0,37 / 0,75); a nagyvállalat tartós hatása 0,07% (v184: 0,30%). A típusszintű elmozdulást három újramért Opten-paraméter viszi: lev_L (1,41 → 1,13) és sb_L (0,47 → 0,37) a nagyvállalatnál, sb_D (0,40 → 0,62) a belpiaci KKV-nál; az átlagos tőkehányad (0,233 → 0,27) emeli, a fii (2 → 8) a rövid távon csökkenti az eredményt. A sorrend (D > E > L) megmarad.

> bizonyíték: `t75` — — őr: ✅ `t75 SZINT: Claude-javaslat (dec. 18) 61-80. negyedev E 0.45 D 1.20 L 0.06 GDP 0.66; L tartosan 0.07`
> *2026-12-23 · FELTÉTELES: javaslat, nem elfogadott kalibráció. A lev és az sb újramérését az Opten-panellel független számítással ellenőrizni kell (a psi-t Tomi R-szkriptje megerősítette, a lev-et és az sb-t nem); a kapcsolt tartozás kihagyása definíciós döntés (vele lev_L 1,51). A javaslat a bbar_g-t és a pibar-t RF0-újraillesztés nélkül változtatja (t75b: rf0_illesztes FIGY). A phi_D cellája (0,047) ellentmond a saját megjegyzésének (0,0475).*

### 🔴 Amit VISSZAVONTUNK — 9 db

*Ezek **nem** kerülhetnek vissza a szövegbe. A dátum és az ok azért van itt, hogy ne kelljen újra levezetni.*

**A11.** "A modell dinamikus szegmens-szintű rho_acc paramétere legalább 0,967."

> bizonyíték: `t46c, t37`
> *2026-08-16 · VISSZAVONVA 2026-08-24: a 0,9673 egy cég-szintű bináris van_hitel státusz leíró perzisztenciája (éves p11−p01=0,8754; n=110 350), nem a modell sokk utáni szegmens-alkalmazkodásának becslése és nem alsó korlátja. A négy teljes évvel rendelkező cégek 92,4%-a egyszer sem váltott státuszt, ezért a szám főként állandó cégheterogenitást mér. A rho_acc horgonyzatlan; marginális/váltó almintás vagy közvetlen szegmens-szintű dinamikus becslés kell.*

**V01.** "Az aggregált GDP-hatás +0,27% … +1,04% minden lépcsőn és paraméterezésen."

> bizonyíték: `t49b` — — őr: ✅ `t49b KORLAT: rho_acc>=0.93 mellett ACCSCALE=100 BK-invalid, GDP nincs kozolve`
> *2026-08-16 · BK-KORREKCIÓ 2026-08-24: a korábbi helyettesítő +0,3%…+2,9%-os sáv sem volt védhető, mert BK-invalid magas-rho pontokat tartalmazott. A jelenleg közölhető, terminálisan determinált főmodellsáv az OPTEN=0 ágon +0,52%…+1,18% (A01).*

**V02.** "Duális gazdaság: a magyar autóipar mindössze 6% hazai köztes inputot használ."

> bizonyíték: `t24; P2-azonosságteszt`
> *2026-08-12 · OK: az IO-mérés hibás — az összegzett köztes felhasználás a nemzeti számlák P2-jének csak 1,8–8,6%-a. A gyökérok MÉG NYITOTT, és az IRÁNYT SEM tudjuk. Doksi: FIGYELMEZTETES_io_tabla_gyanus.md*

**V03.** "A KKV erősebb kamattranszmissziót kap (t_S > t_L)."

> bizonyíték: `t26`
> *2026-08-12 · OK: nem azonosítható — a becsült arány 0,26 és 2,75 között szóródik, semmi sem szignifikáns. Doksi: FIGYELMEZTETES_fo_allitas.md*

**V04.** "A KKV BGG-érzékenysége háromszorosa a nagyvállalatiénak (chi_S = 0,06 vs chi_L = 0,02)."

> bizonyíték: `t50b; Christensen–Dib (2008)`
> *2026-08-16 · OK: a panel a chi_L-t egyáltalán nem azonosítja (n=230, t=-0,78), a szakirodalom pedig EGYETLEN, méret szerint nem bontott chi-t becsül. Javaslat: szimmetrikus alap + scan.*

**V05.** "A chi_j értékek az Opten-panel mediánjai."

> *2026-08-12 · OK: soha nem voltak azok — a hivatkozás téves volt. A tőkeáttétel-adat (lev_S < lev_L) ráadásul nem is támogatja a magasabb KKV-chi-t.*

**V06.** "A KKV hitelhozzáférése erősen reagál a piaci kamatra (a chi/access becsülhető a 2021–24-es panelből)."

> bizonyíték: `t36, t37`
> *2026-08-12 · OK: a 2021–24-es magyar epizód programvezérelt (A04), ezért a piaci kamat varianciája nem azonosítja a piaci kamatra vett rugalmasságot.*

**V07.** "Szegmens-szintű tőke és beruházás a v05-ből."

> *2026-08-11 · OK: reallokációs maradék, nem szerkezeti eredmény. A v06 oldotta meg (szegmens-specifikus rk_j).*

**V08.** "A tőkeáttétel növekedése csökkenti a vállalati forrásköltséget (chi < 0, t = -4,09)."

> bizonyíték: `t50b` — — őr: ✅ `t50b: a chi elojele atfordul a nevezo javitasaval (A: -0.01167 -> C: +0.00857) - a negativ eredmeny mutermek volt`
> *2026-08-16 · OK: MÉRÉSI MŰTERMÉK. Az implicit ráta nevezője év végi állomány, a számlálója évközi kamat; a nevező javítása után az együttható eltűnik, a stabil állományú metszeten pedig pozitívra fordul. Lásd A15.*

---

## A 91 paraméter

| Státusz | db |
|---|---:|
| 🟢 horgonyzott | 32 |
| 🔴 horgonyzatlan | 21 |
| ⚪ származtatott | 17 |
| 🟡 pótolandó | 11 |
| 🟡 feltételes | 10 |

*Az **érték** oszlop a modellből jön futásidőben (`-DOPTEN=0` ág), nem a CSV-ből — kézzel átírt érték nem tud becsúszni.*

### A. saját adat (Opten-panel) — 13 db

| Paraméter | Érték | Státusz | Forrás | Kapcsoló | Doksi |
|---|---:|---|---|---|---|
| `delta` | 0.025 | 🟢 horgonyzott | Opten-panel 2021–24 (0,0242) ÉS Christensen–Dib (2008) 1. tábla (0,025) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `om_E` | 0.18 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `om_D` | 0.37 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `om_L` | 0.45 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `phi_E` | 0.56 | 🟡 feltételes | Opten-panel; a definíciótól függ (ALAP 0,376 vs KÜSZÖB25 0,691) | -DOPTEN / -DDECOMP | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `phi_D` | 0.05 | 🟡 feltételes | Opten-panel; az ALAP definícióban DEFINÍCIÓ SZERINT 0, nem mérés | -DOPTEN / -DDECOMP | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `phi_L` | 0.365 | 🟢 horgonyzott | Opten-panel 2021–24 (0,3649) | -DOPTEN / -DDECOMP | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `lev_E` | 1.6 | 🟢 horgonyzott | Opten-panel medián 1,939 (sáv 1,68–1,94); irodalom k/n=2 (C&D 2008 1. tábla) | -DOPTEN | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) |
| `lev_D` | 1.6 | 🟢 horgonyzott | Opten-panel medián 1,719 (sáv 1,58–1,72) | -DOPTEN | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) |
| `lev_L` | 1.85 | 🟢 horgonyzott | Opten-panel medián 2,337 (sáv 1,81–2,34) | -DOPTEN | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) |
| `shl_E` | 0.2 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `shl_D` | 0.5 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |
| `shl_L` | 0.3 | 🟡 feltételes | Opten-panel, de a 10+ fős körön BELÜLI részesedés — KSH/Eurostat SBS mikrokör-bontás kell az átskálázáshoz (teendők 2.5) | -DOPTEN | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) |

### B. nyilvános magyar makroadat (KSH) — 11 db

| Paraméter | Érték | Státusz | Forrás | Kapcsoló | Doksi |
|---|---:|---|---|---|---|
| `zeta_E` | 0.14 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `zeta_D` | 0.17 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `zeta_L` | 0.155 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `aa_E` | 0.45 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `aa_D` | 0.8 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `aa_L` | 0.6 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) | -DDECOMP |  |
| `sc` | 0.54 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) |  |  |
| `si` | 0.23 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) |  |  |
| `sg` | 0.1 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) |  |  |
| `sx` | 0.6 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) |  |  |
| `sm` | 0.47 | 🟡 pótolandó | jelenleg JV-érték átvitele; KSH-ból pótolandó (teendők 2.4) |  |  |

### C. JV-becsült (MNB WP 2008/9 poszterior) — 28 db

| Paraméter | Érték | Státusz | Forrás | Kapcsoló | Doksi |
|---|---:|---|---|---|---|
| `sigma` | 1.814 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `habit` | 0.646 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `fii` | 2 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9 (strukturális/survey) |  |  |
| `rho_kz` | 0.8 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9 (strukturális/survey) |  |  |
| `rho_z` | 0.5 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9 (strukturális/survey) |  |  |
| `xi_p` | 0.921 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `vth_p` | 0.431 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `xi_x` | 0.81 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag ⚠ HALOTT: a v09 egyenleteire nincs hatása (xi_x csak a szintén halott lam_x-et számolja; vth_x sehol). |  |  |
| `vth_x` | 0.494 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag ⚠ HALOTT: a v09 egyenleteire nincs hatása (xi_x csak a szintén halott lam_x-et számolja; vth_x sehol). |  |  |
| `xi_w` | 0.657 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `vth_w` | 0.185 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `theta_w` | 3 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9 (strukturális/survey) |  |  |
| `hx` | 0.507 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `mu_x` | 0.534 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `gam_i` | 0.761 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `phi_pi` | 1.379 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `nu_b` | 0.001 | 🟡 feltételes | ⚠ KÉTÉRTELMŰ: a regiszter JV-poszteriorként vette át (MNB WP 2008/9), a modellben viszont technikai NFA-/UIP-zárásként működik a lebegő rezsimben. A pontos JV-tábla és a becslési státusz ellenőrzendő. |  |  |
| `om_no` | 0.25 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9 (strukturális/survey) |  |  |
| `eps_qw` | 0.96 | 🟢 horgonyzott | Bernanke–Gertler–Gilchrist (1999) konvenció |  |  |
| `omega_nw` | 0.95 | 🟡 feltételes | ⚠ 2026-10-04 (v11 W0b): a 0,95 NEM a BGG-érték — a BGG/Christensen–Dib túlélési ráta 0,9728, a modell jelölésében omega_nw = 0,9728/beta = 0,9826. Az A01 GDP-sáv ettől függ (F08); a redukált nw-egyenlettel együtt a nettó vagyon kb. 4%-ának megfelelő negyedéves transzfert implikál (W0) | -DOMEGANW (v11) | docs/terv/2026-10-04_v11_W0_nettovagyon_levezetes.md |
| `rho_a` | 0.552 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_x` | 0.625 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_c` | 0.767 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_w` | 0.661 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_i` | 0.488 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_pr` | 0.82 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_mx` | 0.318 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |
| `rho_g` | 0.8 | 🟢 horgonyzott | Jakab–Világi, MNB WP 2008/9, becsült poszterior átlag |  |  |

### D. nem azonosított / több adat kell — 21 db

| Paraméter | Érték | Státusz | Forrás | Kapcsoló | Doksi |
|---|---:|---|---|---|---|
| `chi_E` | 0.06 | 🔴 horgonyzatlan | Opten-panel: chi_S≈+0,002 (alsó korlát); irodalom 0,042–0,067 (C&D 2008; BGG-konvenció). IRÁNY: Loan spreads over the credit cycle (2025) — a KKV-felár tágabban nő szigorú időszakban; méret szerinti SZINT-becslés továbbra sincs. |  | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `chi_D` | 0.06 | 🔴 horgonyzatlan | Opten-panel: chi_S≈+0,002 (alsó korlát); irodalom 0,042–0,067. IRÁNY: lásd chi_E. |  | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `chi_L` | 0.02 | 🔴 horgonyzatlan | NEM AZONOSÍTOTT a magyar panelen (n=230, t=-0,78, rossz előjel). JELÖLT: Levin–Natalucci–Zakrajšek (2004) ~900 US kötvénykibocsátóra becsül — ez definíció szerint a NAGYVÁLLALATI kör, tehát chi_L-re releváns. |  | [kalibracio_bgg_blokk.md](docs/eredmenyek/kalibracio_bgg_blokk.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `psi_E` | 8 | 🔴 horgonyzatlan | Nincs közvetlen becslés. ⚠ AZ IRODALOM AZ ELLENKEZŐ SORRENDET SUGALLJA: a lumpy-investment irodalom (Khan–Thomas 2008; Bachmann–Caballero–Engel 2013) szerint a KIS cégek beruházása rögösebb → psi_S > psi_L. SCAN KELL. |  | [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `psi_D` | 8 | 🔴 horgonyzatlan | Nincs közvetlen becslés. ⚠ Lásd psi_E: az irodalom a jelenlegi méret-sorrend ellenkezőjét sugallja. SCAN KELL. |  | [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `psi_L` | 13 | 🔴 horgonyzatlan | Nincs közvetlen becslés. Khan–Thomas (2008): a kiigazítási-költség paraméterek az AGGREGÁLT eredményt alig mozgatják — alacsony prioritás az A01-hez, de a szektorálishoz nem. |  | [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tsov_E` | 0.175 | 🔴 horgonyzatlan | Nincs szint-becslés. SZERKEZETI TÁMOGATÁS: Bottero–Lenzu–Mezzanotti (JIE 2018) — a szuverén sokk mennyiségi átgyűrűzése méret-SEMLEGES, a reálhatás nem. Ez épp a jelenlegi szerkezetet támogatja (semleges tsov + méret-függő access). |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tsov_D` | 0.175 | 🔴 horgonyzatlan | Lásd tsov_E: Bottero–Lenzu–Mezzanotti (JIE 2018), méret-semleges átgyűrűzés. |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tsov_L` | 0.175 | 🔴 horgonyzatlan | Lásd tsov_E: Bottero–Lenzu–Mezzanotti (JIE 2018), méret-semleges átgyűrűzés. |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tbank_E` | 0.45 | 🔴 horgonyzatlan | IRODALOM VAN: Horváth–Kotlebová–Širaňová (JFS 2018, 36:12–21) — a transzmisszió CSAK a kisvállalati hitelekre teljes. ⚠ ELLENTÉTES a saját magyar mérésünkkel (A16/t25). Lásd F06; a TSCEN=3 semleges alapértelmezés marad. |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tbank_D` | 0.45 | 🔴 horgonyzatlan | Lásd tbank_E: Horváth et al. (2018) vs A16 — ellentétes irány, TSCEN=3 marad. |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `tbank_L` | 0.45 | 🔴 horgonyzatlan | Lásd tbank_E: Horváth et al. (2018) vs A16 — ellentétes irány, TSCEN=3 marad. |  | [FIGYELMEZTETES_fo_allitas.md](docs/figyelmeztetesek/FIGYELMEZTETES_fo_allitas.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `s_kkv` | 0.05 | 🔴 horgonyzatlan | Az IO-alapú számítás NEM ÁLL (FIGYELMEZTETES_io_tabla_gyanus.md). MEGKERÜLHETŐ: OECD TiVA/ICIO Hungary country note + OECD Economic Surveys: Hungary 2026 KKV-fejezet (a KKV-k a hozzáadott érték 54%-át adják). ÚJRASZÁMOLANDÓ. | -DSKKV | [FIGYELMEZTETES_io_tabla_gyanus.md](docs/figyelmeztetesek/FIGYELMEZTETES_io_tabla_gyanus.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `mu_vert` | 0.5 | 🔴 horgonyzatlan | Kerestünk: a beszállítói ár-átgyűrűzés rugalmasságára nem találtunk becslést. A húszból ez az EGYETLEN, amiről a keresés után is azt mondjuk, hogy nincs mit megnézni. | -DMUVERT | [FIGYELMEZTETES_io_tabla_gyanus.md](docs/figyelmeztetesek/FIGYELMEZTETES_io_tabla_gyanus.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `zsov` | 0.5 | 🔴 horgonyzatlan | KÖZVETLENÜL MÉRHETŐ két nyilvános idősorból (magyar szuverén felár vs. BUBOR–EURIBOR különbözet). Irodalmi támpont: Vonnák (MNB WP 2010/1). A húszból ez a legolcsóbb horgony — és tisztán makró idősorból megy. |  | [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `eps_ces` | 6 | 🔴 horgonyzatlan | Magyar markup-becslés LÉTEZIK: Dobrinsky–Kőrösi–Markov–Halpern (JCE 2006, 34(1):92–110). ⚠ DE MÁS OBJEKTUM: nálunk az eps_ces a VÁLLALATTÍPUSOK, az irodalmi markup a TERMÉKVÁLTOZATOK közti helyettesítés. Plauzibilitási sáv, nem horgony. | -DEPSCES | [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `rho_acc` | 0.85 | 🔴 horgonyzatlan | A 0,9673 csak leíró cég-szintű van_hitel státusz-perzisztencia; a cégek 92,4%-a négy év alatt egyszer sem váltott. Főként állandó heterogenitást mér, nem a modell dinamikus szegmens-rho-ját, és nem alsó korlát. Marginális/váltó alminta vagy közvetlen szegmens-dinamika kell. | -DOPTEN / -DRHOACC | [2026-08-16_opten_kalibracio_eredmeny.md](docs/eredmenyek/2026-08-16_opten_kalibracio_eredmeny.md) · [2026-08-21_korlatok_es_teendok.md](docs/terv/2026-08-21_korlatok_es_teendok.md) |
| `lambda_acc_E` | 2 | 🔴 horgonyzatlan | ⚠ CSAK A SZORZAT AZONOSÍTHATÓ (A22): a modell a lambda_acc-ot és az omega_acc-ot külön nem különbözteti meg. Forrásjelölt a szorzatra: EIBIS, EC/ECB SAFE éves kör (magyar + mikro bontással). | -DACCSCALE / -DLAMSCALE | [2026-08-12_access_horgonyzas_eredmeny.md](docs/eredmenyek/2026-08-12_access_horgonyzas_eredmeny.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `lambda_acc_D` | 2.5 | 🔴 horgonyzatlan | ⚠ CSAK A SZORZAT AZONOSÍTHATÓ (A22). Lásd lambda_acc_E. | -DACCSCALE / -DLAMSCALE | [2026-08-12_access_horgonyzas_eredmeny.md](docs/eredmenyek/2026-08-12_access_horgonyzas_eredmeny.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `omega_acc_E` | 0.35 | 🔴 horgonyzatlan | ⚠ CSAK A SZORZAT AZONOSÍTHATÓ (A22). IRÁNY: a pénzügyileg nem korlátozott cégek nettó beruházási rátája ~7,8 pp-tal magasabb, és a hatás kisebb a nagyvállalatoknál. ⚠ A BIS WP 984 magyar program-hatását TILOS omega_acc-nak nevezni (CLAUDE.md). | -DACCSCALE / -DOMSCALE | [2026-08-12_access_horgonyzas_eredmeny.md](docs/eredmenyek/2026-08-12_access_horgonyzas_eredmeny.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |
| `omega_acc_D` | 0.45 | 🔴 horgonyzatlan | ⚠ CSAK A SZORZAT AZONOSÍTHATÓ (A22). Lásd omega_acc_E. | -DACCSCALE / -DOMSCALE | [2026-08-12_access_horgonyzas_eredmeny.md](docs/eredmenyek/2026-08-12_access_horgonyzas_eredmeny.md) · [2026-08-24_D_kategoria_irodalmi_kereses.md](docs/terv/2026-08-24_D_kategoria_irodalmi_kereses.md) |

### E. származtatott vagy technikai — 18 db

| Paraméter | Érték | Státusz | Forrás | Kapcsoló | Doksi |
|---|---:|---|---|---|---|
| `beta` | 0.99 | 🟢 horgonyzott | standard kalibrációs konvenció: negyedéves diszkontfaktor 0,99. A .mod FIXEN beállítja — NEM más paraméterekből számolódik; ellenkezőleg, ő az INPUTJA a lam_p/lam_w-nek. |  |  |
| `lam_p` | 0.00756633 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `lam_x` | 0.0464679 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás ⚠ HALOTT: a v09 egyenleteire nincs hatása (xi_x csak a szintén halott lam_x-et számolja; vth_x sehol). |  |  |
| `lam_w` | 0.0260714 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `nu_uni` | 0.25 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás | -DNUUNI |  |
| `wd_E` | 0.110545 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `wd_D` | 0.490613 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `wd_L` | 0.398842 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `wx_E` | 0.355493 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `wx_D` | 0.0652442 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `wx_L` | 0.579263 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shm_E` | 0.280453 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shm_D` | 0.209632 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shm_L` | 0.509915 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shd_c` | 0.65061 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shd_i` | 0.177439 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shd_g` | 0.141951 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |
| `shd_v` | 0.03 | ⚪ származtatott | más paraméterekből számolódik / technikai zárás |  |  |

---

## Őrök (229 db)

*A füstteszt minden ellenőrzése. Ez a projekt egyetlen olyan nyilvántartása, ami nem tud némán elcsúszni: ha egy állítás megdől, itt megbukik egy sor.*

<details><summary>Teljes lista</summary>

- ✅ opten_panel.csv letezik
- ✅ panel sorszam = 150982 (tenyleges: 150982)
- ✅ irf_v01.csv letezik
- ✅ aszimmetria: |i_S| > |i_L| banki sokkra
- ✅ aszimmetria: |efp_S| > |efp_L|
- ✅ szcenario_v03_hosszutav letezik
- ✅ alap hosszu tavu GDP plauzibilis (0.492%)
- ✅ KKV-tobblet minden szcenarioban (y_S > y_L)
- ✅ szcenario-sorrend: opt > alap > pessz
- ✅ t09 lekepezes letezik
- ✅ t09: 3 szcenario x 5 szegmens
- ✅ t09: minden szegmensben kamatCSOKKENES
- ✅ t21 jv_v05 hosszutav letezik
- ✅ v05 alap GDP plauzibilis (0.426%)
- ✅ v05 realarfolyam plauzibilis (0.8%) - unio-zaras OK
- ✅ v05: meret-aszimmetria minden szcenarioban (i_S > i_L)
- ✅ t22 v05-lekepezes letezik
- ✅ t22: 3 szcenario x 5 szegmens
- ✅ t22: a KKV hitelfelar-nyeresege > nagyvallalatie (modell-eredmeny)
- ✅ t34 jv_v06 hosszutav letezik
- ✅ v06 alap GDP plauzibilis (0.428%)
- ✅ v06: efp_S =/= efp_L a hosszu tavon (-1.01 bp) - a kozos-rk patologia megoldva
- ✅ v06: rk_S =/= rk_L (-0.25 pp) - szegmens-specifikus tokehozam
- ✅ v06 aggregalt GDP = v05 (0.428% vs 0.426%) - a termelesi atalakitas nem mozditotta el
- ✅ t35 v06 chi/psi dekompozicio letezik
- ✅ t35: mind a 7 eset konvergalt
- ✅ t35: a psi_i a steady state-et nem erinti (q=0) - Euler OK
- ✅ t35: chi forditasa MEGFORDITJA a szegmens-sorrendet
- ✅ t29 v07_access hosszutav letezik
- ✅ v07 alap GDP plauzibilis (0.764%)
- ✅ v07 replikacio: y_D=0.870% (kozolt 0.870), y_L=0.772% (kozolt 0.772)
- ✅ t33 v07 kuszob-osszefoglalo letezik
- ✅ t33 replikacio: a KKV>=L kuszob ~101 (a baseline 100 -- borotvael!)
- ✅ t39b calib-kuszob osszegzes letezik
- ✅ t39b: a CALIB=1 ag reprodukalja a kozolt kuszobet (101.0)
- ✅ t39b: JV-keszlettel a kuszob 100 ALATT (94.2) - a szektoralis sorrend megfordul
- ✅ t40 jv_3type stresszteszt letezik
- ✅ t40: mind a 18 kombinacio PF-solverrel megoldodott
- ✅ t40: realarfolyam es NFA plauzibilis savban
- ✅ t40: a tipus-kibocsatas sorrendje a phi_j sorrendje (dokumentalt KORLAT, nem eredmeny)
- ✅ t41 jv_3type_arak stressz letezik
- ✅ t41: mind a 18 kombinacio PF-solverrel megoldodott; ez nem BK-teszt
- ✅ t41: relativar-normalizacio tart (max 6.9e-18) - v01 egyseggyok elkerulve
- ✅ t41: realarfolyam es NFA plauzibilis savban
- ✅ t42 eps_ces erzekenyseg letezik
- ✅ t42: az aggregalt GDP eps_ces-re ERZEKETLEN (sav 0.008 pp)
- ✅ t42: az y_E ELOJELE eps_ces-fuggo (dokumentalt KORLAT, kuszobforma kell)
- ✅ t43 fuggetlen ellenorzes letezik
- ✅ t43: mind a 18 fuggetlen ellenorzes atment
- ✅ t43 SZIMMETRIA: azonos parameterek -> azonos tipusok (max 4.4e-16)
- ✅ t43 NULLA-SOKK: sokk nelkul minden valtozo 0
- ✅ t44 jv_access stressz letezik
- ✅ t44: mind a 18 perfect-foresight futas megoldodott
- ✅ t44: mind a 18 terminalis lokalis BK-ellenorzes atment
- ✅ t44: realarfolyam es NFA plauzibilis savban
- ✅ t45b jv_access kuszob letezik
- ✅ t45b NESTING: ACCSCALE=0 == v08 (elteres 0.0e+00)
- ✅ t45b: veges access-kuszob a JV-magon (ACCSCALE=36.3)
- ✅ t45b: minden kozolt JV access-kuszob terminalisan BK-stabil
- ✅ t46 opten-kalibracio letezik
- ✅ t46: mind a 14 parameter megvan (14)
- ✅ t46: az om_j es az shl_j sulyok 1-re osszegzodnek
- ✅ t46: phi_L = 0.3649 megerositi az atvett 0.365-ot
- ✅ t46: delta = 0.0242 megerositi az atvett 0.0250-et
- ✅ t46: a lev_E = lev_D kenyszeritett egyenloseg NEM ALL (1.939 vs 1.719)
- ✅ t47 opten stressz letezik
- ✅ t47: mind a 36 PF/BK diagnosztika technikailag lefutott
- ✅ t47 TERMINALIS BK: csak OPTEN=0 stabil; az OPTEN=1/2/3 agakon 15 instabil gyok jut 13 eloretekinto valtozora (9/36 stabil)
- ✅ t47 ERVENYES SZINT: a terminalisan determinált GDP-sav 0.52% ... 1.18%
- ✅ t47 REGRESSZIO: OPTEN=0 == t44 baseline (elteres 0.0e+00)
- ✅ t48b opten-kuszob letezik
- ✅ t48b: minden agon letezik veges kuszob
- ✅ t48b: minden kozolt kuszob terminalisan lokalisan BK-stabil
- ✅ t48b: a kuszob-sorrend D < sulyozott KKV < E minden agon
- ✅ t48b: a magas-rho kalibracios ag LEVISZI a kuszobot (36.5 -> 22.3)
- ✅ t48b SZINT: a kuszobok az F01-ben kozolt szamokon (36.5 / 22.3)
- ✅ t49b rho_acc erzekenyseg letezik
- ✅ t49b: a kuszob MONOTON csokken a rho_acc-ban (47.8 -> 17.5)
- ✅ t49b: a GDP-hatas a BK-ervenyes ACC100 pontokon monoton no
- ✅ t49b KORLAT: rho_acc>=0.93 mellett ACCSCALE=100 BK-invalid, GDP nincs kozolve
- ✅ t37 access szegmens-evek letezik
- ✅ t37: az export-KKV hozzaferese 13x a hazaie (12.8x: 61.9% vs 4.8%)
- ✅ t37: a nagyvallalati hozzaferes ALACSONYABB az export-KKV-enal (43.5% < 61.9%)
- ✅ t37 PROGRAMVEZERELTSEG: a BUBOR 12.8 pontot mozgott, a hozzaferes legfeljebb 2.2-et
- ✅ t37: a hazai KKV hozzaferese NOTT a kamatcsucs fele (4.5% -> 5.1%)
- ✅ t50 bgg-blokk letezik
- ✅ t50: a tokeattetel-sorrend L > E > D (2.337 > 1.939 > 1.719)
- ✅ t50: mindharom lev az irodalmi k/n = 2 kornyeken (+-0.4)
- ✅ t50 SZINT: a lev_j ertekek az A07-ben kozolt szamokon (1.939 / 1.719 / 2.337)
- ✅ t50b chi-specifikaciok letezik
- ✅ t50b: a chi elojele atfordul a nevezo javitasaval (A: -0.01167 -> C: +0.00857) - a negativ eredmeny mutermek volt
- ✅ t25 transzmisszio letezik
- ✅ t25: mind a 4 becslesben a NAGYVALLALATI atgyuruzes a magasabb
- ✅ t25: egyik meret szerinti kulonbseg sem szignifikans 5%-on
- ✅ t11 hozzaferes kiigazitott letezik
- ✅ t11: a hozzaferesi res OSSZETETEL-HATAS (nyers 14.3 pp -> kiigazitott 2.5 pp)
- ✅ t12 rata-eloszlas letezik
- ✅ t12 LESZAKADAS: 2023-ban a BUBOR 14.3%, a median KKV-rata csak 4.5% (2021: 2.3%)
- ✅ t12: 2023-ban a ratak mindossze 18.7%-a volt piaci arazasu
- ✅ t13 piaci alminta letezik
- ✅ t13: a piaci alminta rataja a teljes minta tobbszorose (A: 3.5x, B: 3.1x, C: 2.6x)
- ✅ t13: a piaci almintaban a kockazati sorrend ELTUNIK (A 12.92% > C 12.64%)
- ✅ t14 tamogatasi ek letezik
- ✅ t14: 2023-ban az implicit tamogatasi ek 557 Mrd Ft (az allomany 9.6%-a), a cegek 78.5%-a alularazott
- ✅ t15 csatorna-dekompozicio letezik
- ✅ t15: a hatas gyakorlatilag teljesen a SZUVEREN csatornan megy (a banki resz 0.22%) — de a v03 ARCHIV modellen
- ✅ t17 beralkalmazkodas letezik
- ✅ t17: a nominalis bercsokkentes MONOTON csokken a merettel (13.9% > 7.6% > 5.8%)
- ✅ t17: GYENGE nominalis merevseg 2023-24-ben (10.1% csokkentett, csak 2.8% fagyasztott)
- ✅ t25b transzmisszio-CI letezik
- ✅ t25b: mind a 4 becslesben L > S (egyiranyu pontbecslesek)
- ✅ t25b: mind a 4 CI TARTALMAZZA a nullat - a kulonbseg nem szignifikans
- ✅ t25b: 0 szignifikans kulonbseg (max |t| = 1.85)
- ✅ t51 kuszobfelulet-kontur letezik
- ✅ t51: a teljes kozolt nullkontur BK-ervenyes racspontok kozt fekszik
- ✅ t51 KONTUR: a kuszob MONOTON csokken a rho_acc-ban (47.8 -> 17.5)
- ✅ t51 SZINT: a kontur vegpontjai az F01-ben kozolt szamokon (47.8 / 22.2)
- ✅ t52e szorzat-azonossag letezik
- ✅ t52e SZERKEZET: a modell CSAK a lambda*omega szorzatot azonositja a BK-ervenyes tartomanyban (max elteres 0.0e+00 pp)
- ✅ t52e: az 2500-as kontrollcsoport mind az 5 pontja BK-ervenyes
- ✅ t52b lam-om kontur letezik
- ✅ t52b: a kuszob-kontur IZO-SZORZAT gorbe (12 pont, a szorzat relativ szorasa 0.08%)
- ✅ t52b SZINT: a szorzat-kuszob a kozolt 500-on (500.1)
- ✅ t52b: a kuszob-omega MONOTON csokken a lambda-ban (100.0 -> 3.6)
- ✅ t52d lam-om atlo letezik
- ✅ t52d: mindket atlobeli kuszob terminalisan lokalisan BK-stabil
- ✅ t52d HID: az atlo visszaadja a t48b/t51 kuszobeit (22.36 / 36.56 vs 22.3 / 36.5)
- ✅ t52c marginalis scan letezik
- ✅ t52c: a "csak lambda" es a "csak omega" metszet AZONOS
- ✅ t52c DIAGNOZIS: a kvadratikussag a KOZOS skalazas mutermeke (egyutt 10.5x vs egy-lepcso 1.6x)
- ✅ t53d dekomp-regresszio letezik
- ✅ t53d REGRESSZIO: a -DDECOMP=0 ag == t44 baseline (elteres 6.7e-16)
- ✅ t53b dekomp-kuszob letezik
- ✅ t53b: minden dekompozicios agon letezik veges kuszob
- ✅ t53b: minden kozolt dekompozicios kuszob terminalisan BK-stabil
- ✅ t53b FO ALLITAS: a KKV-eredmeny NEM technologiai mutermek (technologia azonos 1.03x, csak penzugyi 1.01x)
- ✅ t53b SZINT: a kuszobok a kozolt szamokon (22.36 / 22.62 / 22.95)
- ✅ t56 v10 ellenorzes letezik
- ✅ t56 v10: minden ellenorzes rendben, a FOREIGN ag technikailag helyes (31/31)
- ✅ t56 SZINT: az EKB-atgyuruzes euroban becsapodaskor (0.69 / 0.73)
- ✅ t58 chi-szimm kuszob letezik
- ✅ t58 KONTROLL: az aszimmetrikus ag bitre visszaadja a t48b kuszobot
- ✅ t58 FO ALLITAS: szimmetrikus chi mellett a KKV-L hozzaferesi csatorna nelkul is pozitiv es nincs kuszob
- ✅ t58 SZINT: KKV-L hozzaferesi csatorna nelkul (aszimm -0.26 / -0.41, chi=0.04 +0.17 / +0.07)
- ✅ t61 v11 nwspec letezik
- ✅ t61 v11: NWSPEC=0 bitre a v10, NWSPEC=1/2 BK-stabil mindket rezsimben
- ✅ t61g A25 ROBUSZTUS: chi=0.04 mellett NWSPEC=0/1 es harom omega_nw mellett nincs kuszob
- ✅ t61g SZINT: aszimm. kuszobok 19.55 .. 41.14
- ✅ t61g SZINT: az A01 GDP-sav omega_nw-fuggo (0.95: 0.52..1.18; 0.9826: 0.30..0.68; teljes nw 0.9826: 0.34..0.83)
- ✅ t61g KORLAT: teljes nw-egyenlet es OPTEN=1 mellett a tartos fixpont polushoz er
- ✅ t62 v11 kulso zaras tablai leteznek
- ✅ t62b A27: friss sulyokkal az euro-rezsim ACCSCALE=100 mellett nem stabil, a lebego mindig az
- ✅ t62d SZINT: a lassu modusz euroban |z|=0.994, bstar-reszvetel 0.134; lebegoben |z|=0.945, 0.005
- ✅ t62b EXTCLOSE: a gyenge zaras helyreallitja a BK-t (max |z| 0.970), a belepeskori kamatesesbol a zaras resze v09-ben -1.76 pp
- ✅ t62 SZINT: a bejelentes utan egy evvel a GDP a bazis alatt (-0.71% / -1.86%)
- ✅ t62e SZINT: a tartos GDP-hatas a zaras rugalmassagan mulik (nu 0.25: 0.84%; 0.025: 0.97%; 0.001: 4.43%, adossag 62.5% GDP)
- ✅ t63 v11 szuveren felar csatorna tablai leteznek
- ✅ t63b SOVCSAT: a tartos fixpont zarasfuggetlen, ha a szuveren felar euroban nem eri a hazai kamatot (0.82% / 1.26%)
- ✅ t63b SZINT: a bejelentesi visszaeses az UIP-ben szereplo felarbol jon (-0.05% vs -0.96%)
- ✅ t63b SZINT: a javasolt v11-agon a 20 eves GDP-hatas 0.73% / 1.04%, sav 0.44..1.04 / 0.59..1.53, KKV-kuszob 37.7/44.0, 22.4/35.0
- ✅ t64c v11 vegleges kalibracio tablaja letezik
- ✅ t64c SZINT: a vegleges v11-alapagon a 20 eves GDP-hatas 0.52%, sav 0.26..0.86, regi zarassal 15/13
- ✅ t65 v11 fiskalis blokk tablai leteznek
- ✅ t65b SZINT: a fiskalis blokk a hazai reszen nyilvantartas (adossag -10.73% eves GDP, ado -2.15%, kozvetlen megtakaritas -1.50%, BK 26/26)
- ✅ t65b SZINT: a kulfoldi tulajdonu resz nyeresege 0.67% GDP/ev, fogyasztas +2.23 pp, GDP +0.15 pp (regi beallitason -1.03 pp)
- ✅ t65b SZINT: a lejarati szerkezet lassitja a megtakaritast (5. ev -0.61% vs -1.53%, 1. ev +0.54% vs -0.05%)
- ✅ t66 v11 nyugdijasblokk tablai leteznek
- ✅ t66b SZINT: a nyugdijasblokk sulyjavitasa onmagaban kicsi (GDP +0.01 pp, fogyasztas -0.01 pp), beagyazas 3e-14, BK 40/40
- ✅ t66b SZINT: a nyugdijemeles adobol nem noveli az aggregalt fogyasztast (-0.20%), GDP +0.31%, foglalkoztatas +1.78%, realber -3.27%
- ✅ t66b SZINT: a megtakaritas nyugdijra (P szabaly) 28.8% realnyugdij, GDP +0.48 pp, realber -4.70 pp; regi zarassal 15/13
- ✅ t67 v11 konszolidacios tablak leteznek
- ✅ t67b SZINT: a konszolidacios kapcsolo tiszta bovites (beagyazas 0, palya 2e-17, adossag -21.43% eves GDP, ricardoi 0, BK 13/13)
- ✅ t67b SZINT: a megszoritassal az euro GDP-hatasa +0.21 / -0.02 / -0.29%, a megszoritas onmagaban -0.30 / -0.54 / -0.80%, az euro felteteles hatasa 0.517-0.519 pp (tartosan C+G +0.17, X -0.38, M -0.30 pp)
- ✅ t67b SZINT: a hianykriterium es az inflacio (hiany a 2./3. evben -2.58 / -3.28 pp, regi szaballyal -2.45 / -2.88 pp; inflacio -0.004 pp, az euroe -0.60 pp; hatarkoltseg -0.24 / -0.04 / -0.12%)
- ✅ t67b K6: az elore rogzitett elojel-varakozas reszben nem teljesult (1. ev GDP +0.10%, inflacio az 1./2. evben -0.0174 / +0.0003 pp)
- ✅ t68 v12 tablak leteznek
- ✅ t68b SZINT: a v12 tiszta bovites es visszaadja a reviewer szamait (nesting 0, reviewer 182/184, BK 24/24)
- ✅ t68b SZINT: a v12 euro-hatasa es a hozzaferesi csatorna (GDP 16-20. ev +0.39%, sav +0.23...+0.56%; a csatorna +0.006 pp, KKV-L +0.036 pp)
- ✅ t73 v12 fiskalis blokk tablai leteznek
- ✅ t73b SZINT: a fiskalis blokk a v12-n is nyilvantartas a hazai reszen (adossag -10.73% eves GDP, ado -2.15%, BK 26/26)
- ✅ t73b SZINT: a v12-n a kulfoldi tulajdonu resz nyeresege 0.68% GDP/ev, fogyasztas +1.74 pp, GDP +0.09 pp (regi beallitason -0.73 pp)
- ✅ t73b SZINT: a v12-n a lejarati szerkezet lassitja a megtakaritast (5. ev -0.65% vs -1.57%, 1. ev +0.49% vs -0.06%)
- ✅ t70 v12 nyugdijasblokk tablai leteznek
- ✅ t70b SZINT: a v12-n a nyugdijasblokk sulyjavitasa onmagaban kicsi (GDP +0.01 pp, fogyasztas +0.00 pp), BK 40/40
- ✅ t70b SZINT: a v12-n a nyugdijemeles az aggregalt fogyasztast kisse noveli (+0.19%), GDP +0.47%, foglalkoztatas +1.68%, realber -2.63%
- ✅ t70b SZINT: a v12-n a megtakaritas nyugdijra (P szabaly) 28.8% realnyugdij, GDP +0.73 pp, realber -3.78 pp; regi zarassal 13/13
- ✅ t71 v12 konszolidacios tablak leteznek
- ✅ t71b SZINT: a konszolidacios kapcsolo a v12-n is tiszta bovites (beagyazas 0, adossag -21.43% eves GDP, BK 13/13)
- ✅ t71b SZINT: a v12-n a megszoritassal az euro GDP-hatasa -0.08 / -0.43 / -0.84%, a megszoritas onmagaban -0.46 / -0.82 / -1.22%, az euro felteteles hatasa 0.384-0.386 pp (tartosan C+G -0.17, X -0.63, M +0.07 pp)
- ✅ t71b SZINT: a v12-n a hiany es az inflacio (hiany a 2./3. evben -2.57 / -3.26 pp; inflacio -0.027 pp, az euroe -0.55 pp)
- ✅ t71b K6: az elore rogzitett elojel-varakozas a v12-n teljesul (1. ev GDP -0.08%, inflacio az 1./2. evben -0.035 / -0.027 pp)
- ✅ t72 v12 haztartasi felar tablai leteznek
- ✅ t72b SZINT: a haztartasi felar kapcsoloja tiszta bovites (alapag 2e-16, nulla atgyuruzes 0, analitikus adossag 0, BK 11/11)
- ✅ t72b SZINT: a haztartasi felar es a kulso zaras (fogyasztas az 1-10. evben +0.86 ... +2.19%, GDP a 16-20. evben -0.12 ... +0.08%, a hazai kamat tartosan +55.25 bp)
- ✅ t69 v13 tablak leteznek
- ✅ t69b SZINT: a v13 tiszta bovites (nesting 0, referencia 27/27, BK 74/74, PRESET 0)
- ✅ t69f SZINT: a v13 jeloltjei (16-20. ev GDP: kozponti +0.38%, javitott +0.09%; belpiaci KKV +0.89% / +0.51%)
- ✅ t69f SZINT: a v13 uj alapertelmezese (16-20. ev GDP +0.17%, GNI +0.42%, fogyasztas +0.50%; SOVCSAT=1-gyel GDP +0.10%, KODJAV nelkul +0.15%)
- ✅ t69f SZINT: uzleti beruhazas BIZBER=1 (16-20. ev GDP -0.05%, GNI +0.21%, fogyasztas +0.57%; tartos GDP -0.12%)
- ✅ t69f SZINT: chi a BGG-szerzodesbol CHIBGG=1 (16-20. ev GDP +0.16%, 3%-os felarral +0.13%, BIZBER-rel -0.06%)
- ✅ t74 BGG chi-kalibracio letezik
- ✅ t74 SZINT: BGG chi (ellenorzes 0.0405; hiteles cegek, 2%: 0.0503 / 0.0448 / 0.0421)
- ✅ t75 a v184 eredeti fajlja es a munkapeldany letezik
- ✅ t75 SZERKEZET: a v184 eredeti .mod fajljai valtozatlanok (sha256)
- ✅ t75 SZERKEZET: a munkapeldany modellblokkja beture azonos a v184-gyel
- ✅ t75 kalibracios futasok letezik
- ✅ t75 REGRESSZIO: a munkapeldany a v184 oszloppal az eredeti futas (1.2e-15) es Samu palyatablaja (5.2e-14)
- ✅ t75 SZINT: v184 kozponti (3-5 / 61-80. negyedev) E 0.53/0.63 D 0.81/0.71 L 0.40/0.37 GDP 0.62/0.75
- ✅ t75: mind a 15 valtozat megoldva es BK-stabil harom rezsimben
- ✅ t75 SZINT: Claude-javaslat (dec. 18) 61-80. negyedev E 0.45 D 1.20 L 0.06 GDP 0.66; L tartosan 0.07
- ✅ t53c dekomp BK-stressz letezik
- ✅ t53c: mind a 45 PF/BK diagnosztika technikailag lefutott
- ✅ t53c KORREKCIO: az OPTEN1 ACC100 racs pontosan 0/45 terminalis BK-stabil (gyok/elo=15/13)
- ✅ t53 dekomp-agak letezik
- ✅ t53: mind a 18 dekompozicios PF/BK diagnosztika lefutott
- ✅ t53 KORREKCIO: OPTEN0 9/9 BK (13/13), OPTEN1 0/9 BK (15/13)
- ✅ t53 ELLENPROBA (BK-ervenyes OPTEN0): a sulyozas modja nem szamit (1.414 vs 1.415 pp)
- ✅ parameter-regiszter es ertek-dump letezik
- ✅ t54 REGISZTER: a parameterek.csv es a _params_dump.csv ugyanazt a 91 parametert fedi (0 elteres)
- ✅ t54 REGISZTER: minden parameter kap hatas-minositest (aktiv/halott/orokolt)
- ✅ t54 HALOTT: a 3 halottnak jelolt parameter egyike sem szerepel a v09 model blokkjaban (xi_x, vth_x, lam_x)
- ✅ t54: a beta a .mod-ban FIXEN 0.99 (nem szarmaztatott ertek)
- ✅ t54 alapertelmezes-konfliktus regiszter letezik
- ✅ t54 KONFLIKTUS: mind a 2 dokumentalt alapertelmezes-konfliktus a leirt allapotban (K01 chi 1, K02 lev 1)
- ✅ t54 KONFLIKTUS: minden konfliktus letezo allitasra hivatkozik
- ✅ t00 PHILLIPS: az aszimmetrikus arsokkok (eps_md / eps_mx) egyik szcenarioban sincsenek hajtva
- ✅ t00 SZERKEZET: mind a 4 modell-vonal megvan, README-vel
- ✅ t00 SZERKEZET: a FO MODELL a helyen van (1_fo_vonal_jv)
- ✅ t00 SZERKEZET: minden futtato letezo .mod-ot hiv (48 futtato, 42 modell)

</details>
