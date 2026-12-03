/*
 * jv_dsge_v13.mod -- a v12 (da98d3d) KIEGESZITESE uj kapcsolokkal (munkanev: jv_dsge_v12k)
 * =====================================================================
 * A jv_dsge_v12.mod masolata. Az uj kapcsolok KIKAPCSOLVA (alapertelmezes)
 * a modell BITRE a v12: az uj valtozok, parameterek es egyenletek forditasi
 * idoben ki sem kerulnek. Futtato: futtato/check_v13.m (t69-t69f).
 *
 * 1. KOZOS FISKALIS BLOKK: -DFISCK=0|1 (alap 0)
 *    A helyi fiskalis blokk szunet nelkul (levezetes: fiskalis_blokk_levezetes
 *    v3.4; leiras: helyi_es_kozos_fiskalis_blokk.pdf, II. resz). A v12 sajat
 *    -DFISCAL=1 blokkjaval NEM kapcsolhato egyutt (kozos valtozonevek).
 *    Szerkezet:
 *      - ket adossag: forint (1-fxsh) es deviza (fxsh), kulon hozammal:
 *          rsh = r + kap_x*sov - eurm*(gap_hx - gap_inf)
 *          rsx = kap_x*sov + uni*r
 *        (kap_x: a szuveren felarbol a kozos resz; gap_hx: a forint-euro
 *        hozamres, ebbol gap_inf az inflacios resz);
 *      - tobbeves allampapir: eloretekinto hozam (rho_nh, rho_nx) es az
 *        allomany atlagkamata (rho_mh, rho_mxg);
 *      - adossagegyenlet novekedessel es inflacioval (qbar = rgbar/pg), a
 *        devizaadossag atertekelodesevel;
 *      - bevetel: automatikus (tax_ratio*(y + gdp_price)) + adossagszabaly
 *        (phi_b, felezesi ido -DFELEZES negyedev);
 *      - a teher tax_cash hanyada a likviditaskorlatos haztartasokon (c_no);
 *      - a kulfoldiek kamatjovedelme (fpay) a kulso pozicioban (bstar).
 *    Alkapcsolok (csak FISCK=1 mellett hatnak):
 *      -DFISCPAUSE=<n>  az adossagszabaly szunetel az elso n negyedevben
 *                       (0 = kozos blokk, ALAP; 32 = a helyi blokk)
 *      -DBBARK (2.7737 = 69% eves GDP)   -DFXSH (0.294)
 *      -DTHETAH (0.2227, kulfoldi forinttulajdon)  -DTHETAX (0.968)
 *      -DKAPX (0.25)  -DGAPHX (0.00375)  -DGAPINF (0.00125)
 *      -DTAXRATIO (0.344)  -DTAXCASH (0.25, sav 0-0.5)  -DFELEZES (20)
 *      -DRHONH (0.918)  -DRHONX (0.972)  -DRHOMH (0.918)  -DRHOMX (0.972)
 *    Csomagok: az eps_revenue (diszkrecios bevetel), az eps_ftrans (transzfer)
 *    es a debt_target (adossagcel) exogen palya, alapbol 0; a futtato a
 *    shocks blokkon at vagy az oo_.exo_simul felulirasaval adhatja meg.
 *    A -DFOREIGN=1 aggal nincs levezetve (forditasi hiba).
 *
 * 2. NETTOVAGYON-JAVITAS A MERT FELARAS ARANNYAL: -DNWKAM=0|1 (alap 0)
 *    !! 2026-11-16: a 03_FABLE_JELENTES szerint NEM KOVETKEZETES (csak a levonast
 *    szukiti, a tokeattetelt nem); a kovetkezetes forma a -DLEVKAM=1. Csak osszevetesre.
 *    A v12 -DNWFIX=1 a felarat a TELJES kotelezettsegre (lev_j - 1) vonja le.
 *    1 = a levonas a kotelezettsegek felarat hordozo reszere szorul:
 *          - gam_nwx*(lev_j - 1)*nwk_j*(tsov_j*sov(-1) + tbank_j*bank(-1))
 *        nwk_j: a felarat hordozo kotelezettseg aranya, Opten 2017-2025
 *        (szallitoi_v94): (bankhitel + kolcson + szallitok + hosszu lejaratu
 *        egyeb) / kotelezettsegek = E 0.5249, D 0.5192, L 0.5073 (alap,
 *        2026-11-12 ota). Csak bankhitel + kolcson (kotelezettseg_v78):
 *        E 0.1897, D 0.1627, L 0.1397 (-DNWKE=0.1897 -DNWKD=0.1627 -DNWKL=0.1397).
 *        -DNWKE / -DNWKD / -DNWKL: feluliras. Csak NWFIX=1 mellett hat.
 *
 * 3. KONZISZTENS ALLANDOSULT ALLAPOT: -DSSKONZ=0|1 (alap 0)
 *    A KALIB tokehanyada (zeta_j, atlag 0.097) es munka/import aranya (aa_j,
 *    0.12-0.14) nincs osszhangban a modell sajat makrosulyaival:
 *      (a) 1% tobblettoke a GDP-hez zeta*G = 0.174 szazalekpontot ad
 *          (G = sc+si+sg+sx, a brutto ertekesites / GDP), a fenntartasa si =
 *          0.267-be kerul; a konzisztens suly delta/rk*zeta*G = 0.11-0.12.
 *          Emiatt a tobblettoke tartosan csokkenti a fogyasztast.
 *      (b) a koltseghanyadok szerint az import a brutto kibocsatas 78%-a
 *          (sum om*(1-zeta)*(1-aa)), a makrosulyok szerint sm/G = 44%.
 *    1 = a zeta_j es az aa_j SZINTJE ujraszamolodik, az E/D/L ARANYOK (Opten)
 *        valtozatlanok:
 *        zeta_j <- kz*zeta_j, hogy az om-sulyozott atlag -DZETABAR legyen
 *          (alap 0.233 = brutto mukodesi eredmeny / (hozzaadott ertek +
 *          importalt koztes termek), Eurostat nasa_10_nf_tr, S11, 2017-2025
 *          atlag, sav 0.213-0.245; az importalt koztes resz az OECD ICIO 2025
 *          szerint a koztes felhasznalas 46.1%-a);
 *        aa_j <- ka*aa_j, hogy sum om*(1-zeta)*(1-aa) = -DIMPQ legyen (alap:
 *          a modell sajat sm/G erteke, igy a (b) azonossag pontosan teljesul;
 *          az S11 + ICIO fuggetlen merese 0.464).
 *        A shm_j importsulyok az uj aa_j-bol ujraszamolodnak.
 *    Ezzel a konzisztens beruhazasi suly 0.26-0.30 (si = 0.267 belefer), a
 *    munka jovedelemhanyada G*sum om*(1-zeta)*aa = 0.58 (S11: D1/GVA 0.56).
 *    Korlat: a modell a teljes GDP-t vallalati termeleskent kezeli (az S11 a
 *    GDP fele).
 *
 * 4. A MUNKASULYOK OSSZEGE: -DSHLNORM=0|1|2 (alap 0)
 *    Az aggregalt munka ll = shl_E*l_E + shl_D*l_D + shl_L*l_L. A KALIB
 *    sulyainak (Tomi, Samu, Tomi) osszege 1.0712, nem 1: ha minden tipus
 *    munkaja 1%-kal no, az ll 1.07%-kal. Az ll a ber-MRS-be (fii*ll) es a
 *    likviditaskorlatos haztartas jovedelmebe (c_no = w + ll) megy.
 *    1 = a mert sulyok az osszegukkel osztva (az E/D/L aranyok maradnak):
 *        0.0567 / 0.5237 / 0.4196.
 *    2 = a modell sajat koltseghanyadaibol, ahogy a shm_j az importbol:
 *        shl_j = om_j*(1-zeta_j)*aa_j / sum (a vegleges zeta_j, aa_j-bol,
 *        tehat SSKONZ=1 mellett az ujraszamolt ertekekbol).
 *    A SSKONZ utan all. A tobbi kapcsolotol fuggetlen.
 *
 * 5. HITELFELVEVO HAZTARTAS PUHA HITELKORLATTAL: -DHHB=0|1 (alap 0)
 *    !! 2026-11-16: a 03_FABLE_JELENTES ezt a format vetette el (a nagysag egy becsles
 *    nelkuli rugalmassagon mulik); a javasolt forma a -DHHB=2. Csak osszevetesre.
 *    Terv: haztartas_v96/terv_hhb.md, szamok: haztartas_v96/README.md.
 *    Harom csoport: megtakarito (Euler r-rel, valtozatlan), hitelfelvevo
 *    (om_b), likviditaskorlatos (om_no). A hitelfelvevo:
 *      c_b = Euler a sajat hitelkamatan (habit, sigma, mint c_o)
 *      r_b = r + hhp*(sov + bank) + nu_hh*(d_b - inc_b)     (puha korlat)
 *      rbe = rho_hh*rbe(-1) + (1-rho_hh)*r_b               (az allomany kamata)
 *      x_b*d_b = x_b*(1+R_b)*d_b(-1) + x_b*(rbe(-1) - infl) + c_b - (1+R_b*x_b)*inc_b
 *      inc_b = w + ll [- tax_b*(tax_debt + tax_auto + rev_disc)/(om_b*sc), FISCK=1]
 *      c = (1 - om_no - om_b)*c_o + om_no*c_no + om_b*c_b
 *    -DOMB (0.30, HFCS 2021: az adosok 29.6%-a, jovedelemreszuk ~0.38),
 *    -DOMNOB (om_no HHB mellett, 0.15; a mostani 0.25 egy resze adosnak szamit),
 *    -DXB (adossag / negyedeves fogyasztasuk, 4.9: Eurostat hitel 18.2% GDP),
 *    -DRB (allandosult negyedeves realkamatuk, 0.0176 = 1/beta-1 + 3%/4),
 *    -DHHPB (0.5, a felar atgyuruzese; feltevés), -DNUHH (0.0035, a puha korlat
 *    meredeksege; nagysagrend a szlovak adossagnovekedesbol), -DRHOHH (0.95),
 *    -DTAXB (0.30, a fiskalis teher hitelfelvevoi resze), -DHHSH (0.37, a
 *    forint-allampapir haztartasi resze; int_s a kamatjovedelmuk valtozasa).
 *    PENS=1-gyel nem kapcsolhato egyutt. A tartos allapotban r_b = 0, tehat a
 *    tobbletadossag d_b - inc_b = -hhp*(sov+bank)/nu_hh.
 *
 * 6. VISSZAADAS SZOCHON KERESZTUL: -DSZOCHO=0|1 (alap 0; csak FISCK=1 mellett)
 *    A kozos blokk adossagszabalyanak adoja (tax_debt, benne a kamatmegtakaritas
 *    visszaadasa) sz_debt hanyadban munkaado (szocho), a tobbi egyosszegu.
 *    A v59 (model/v59_szocho.mod) atvitele:
 *      szw = sz_debt*tax_debt/wlc,   wf = w + szw
 *      wz_j = aa_j*wf + (1-aa_j)*rer,   l_j = z_j - rho_z*(wf - wz_j)
 *    A haztartas brutto bere (w) es a berszabas valtozatlan; a koltsegvetes
 *    bevetele ugyanaz, csak az incidencia mas: a likviditaskorlatos (es HHB
 *    mellett a hitelfelvevo) haztartas csak a (1-sz_debt) reszt fizeti.
 *    -DSZD (sz_debt, alap 1), -DWLC (a munkakoltseg / GDP; alap -1 = a modell
 *    sajat G*sum om*(1-zeta)*aa erteke, SSKONZ mellett 0.58, v12-ben 0.23).
 *
 * 7. A FELAR-ATGYURUZES A HITELES CEGEK TOKEJERE: -DSBAR=0|1 (alap 0)
 *    03_FABLE_JELENTES S4: a szuveren es a banki felar csokkenese csak a
 *    hitellel rendelkezo cegek forraskoltseget csokkenti. Az efp-ben (es az
 *    efpA-ban) a felar-tagot a tipus tokejenek ezzel a reszevel sulyozzuk:
 *      efpA_j = chi_j*(q_j + k_j - nw_j) + sb_j*(tsov_j*sov + tbank_j*bank)
 *    A nettovagyon-javitast (NWFIX/NWKAM) nem erinti (az a felarat hordozo
 *    kotelezettsegekre mar merve van). Opten 2017-2025, a v78/v94 mintaja
 *    (sbar_v100): a targyi eszkoz aranya a bankhitellel vagy kolcsonnel
 *    rendelkezo ceg-eveknel E 0.60, D 0.40, L 0.47 (alap; -DSBE/-DSBD/-DSBL).
 *    Csak bankhitel: 0.57 / 0.37 / 0.43; valaha volt bankhitele: 0.74 / 0.49 / 0.57.
 *
 * 8. ERZEKENYSEGI PARAMETEREK (alapjuk -1 = a v12 erteke; reprodukalhatosag a
 *    v90 / v101 meresekhez es a 03_FABLE_JELENTES K2, K5 pontjahoz):
 *    -DSIGW=<x>  a sigma a ber-MRS-ben (az Euler sigmaja 1.814 marad); a
 *                vagyonhatas erossege, sav 0.3-0.9 (sigw_v90, lottos irodalom).
 *    -DNUB=<x>   a kulso zaras adossagrugalmassaga (nu_b, EXTCLOSE>=1 mellett
 *                nu_uni is); v12: 0.001, a jelentes javaslata 0.0025 (0.001-0.005).
 *    -DEXPEL=<e> az export hosszu tavu arrugalmassaga: mu_x = e*(1-hx); v12:
 *                0.534/0.493 = 1.083.
 *    (Az eps_ces mar a v12-ben is kapcsolo: -DEPSCES, alap 6.)
 *
 * 9. CELPALYAS ADOSSAGSZABALY: -DDRULE=0|1 (alap 0; csak FISCK=1 mellett)
 *    A kozos blokk szabalya (tax_debt = phi_b*(bg(-1) - debt_target)) mellett a
 *    vegallapot a phi_b - (qbar - 1) nevezon mulik: a felezesi ido (FELEZES)
 *    10 / 20 / 40 negyedev mellett a tartos adossagrata -3.8 / -7.3 / -14.4 pp.
 *    1 = hianycelos szabaly adossagkorrekcioval es simitassal (Fable javaslata):
 *      tax_debt = (1-tax_pause)*( rho_T*tax_debt(-1)
 *                 + (1-rho_T)*(D + (qbar-1)*bT(-1) - tax_auto - rev_disc)
 *                 + phi_b*(bg(-1) - bT(-1)) )
 *      D  = inth + intx + qbar*bbar_x*dep - qbar*bbar_g*infl + sg*g + ftrans
 *      bT = bbar_g*(y + gdp_price) + debt_target     (-DDRT=1: valtozatlan rata)
 *      bT = debt_target                              (-DDRT=0: valtozatlan szint)
 *    A vegallapotban bg = bT, fuggetlenul a phi_b-tol (az csak a sebesseg), es a
 *    szabaly adoja pontosan a kamatmegtakaritast adja vissza.
 *    -DRHOT (rho_T, alap 0.5), -DDRT (alap 1).
 *
 * 10. TOKEATTETEL A KAMATOZO ADOSSAGRA: -DLEVKAM=0|1 (alap 0)
 *    A NWKAM csak a felar-levonast szukiti, a kockazatmentes kamat es a
 *    lev*(ret - r) tokeattetelesztett hozam tovabbra is a teljes kotelezettsegen
 *    fut (Fable: kovetkezetlen). 1 = a tokeattetel ujradefinialasa:
 *      lev_j <- 1 + (lev_j - 1)*lv_j,  azaz (sajat toke + kamatozo adossag) / sajat toke,
 *    es a NWFIX-levonas a teljes (uj) lev_j - 1 adossagon (NWKAM-mal nem
 *    kapcsolhato egyutt: kettos szukites lenne). A modell eszkoze allotoke; a
 *    szallitoi tartozas a forgotokevel szemben all, ezert nincs benne.
 *    lv_j (Opten, szallitoi_v94): bankhitel + kolcson + hosszu lejaratu egyeb
 *    (kapcsolt hitel, lizing, kotveny) / kotelezettsegek = E 0.3691, D 0.3937,
 *    L 0.3297 (alap; -DLVE/-DLVD/-DLVL). Szukebb (Fable): csak bankhitel + kolcson
 *    0.179 / 0.173 / 0.137. A chi_j valtozatlan (a regi tokeattetelhez volt
 *    beallitva; erzekenyseg).
 *
 * 11. TORLESZTESI KORLATOS HITELFELVEVO: -DHHB=2 (a 03_FABLE_JELENTES 4. szakasza)
 *    Mint a -DHHB=1, de a hitelfelvevonek nincs Euler-egyenlete: a fogyasztasa
 *    a koltsegvetesi korlatbol jon, az adossagat a jovedelemaranyos
 *    torlesztesi korlat (JTM) koti, es az allomany (1-rho_db) resze ujul meg
 *    negyedevente:
 *      r_b = r + hhp*(sov + bank)                 (nincs adossagfuggo felar)
 *      d_b = rho_db*d_b(-1) + (1-rho_db)*(w + ll - rbe/(r_bss + kap_b))
 *    kap_b a negyedeves toketorlesztes. A tartos tobbletadossag
 *    -hhp*(sov+bank)/(r_bss + kap_b), a nu_hh-tol fuggetlen.
 *    -DRHODB (0.925: az uj hitelszerzodesek az allomany kb. 30%-a evente),
 *    -DKAPB (0.028: 75% jelzalog kb. 15 ev, 25% fogyasztasi hitel kb. 4 ev
 *    hatralevo futamidovel; HFCS E3 aranyok). Mindketto nagysagrendi becsles.
 *
 * 12. KISERLET: -DSWAPED=1 (alap 0) -- az exportalo (E) es a belpiaci (D) KKV
 *    PENZUGYI parametereinek felcserelese: tokeattetel (lev, LEVKAM utan),
 *    hozzaferes (mu_acc, lambda_acc, omega_acc), SBAR mellett sb, NWKAM mellett
 *    nwk. A valos (termelesi, export-, keresleti) parameterek maradnak. Azt meri,
 *    mennyit szamit a finanszirozas a keresleti oldalhoz kepest.
 *
 * 16. A FELAR TOKEATTETEL-RUGALMASSAGA A BGG-SZERZODESBOL (M1, 2026-11-18):
 *    FELRETEVE 2026-12-03: nem dolgozunk vele; lasd src/modell/felreteve_M1_M2/README.md
 *    -DCHIBGG=0|1 (alap 0). 1 = chi_j = CHIE / CHID / CHIL (alap 0.0503 /
 *    0.0448 / 0.0421): a BGG (1999) szerzodes mu = 0.12, eves felar 2% es a
 *    HITELES CEGEK tokeattetele mellett (lev_c = 1 + (lev - 1)/sbar_j;
 *    1.52 / 1.73 / 1.88; a sajattoke-arany helyett kozelitoleg az SBAR-arany).
 *    Szamitas: src/modell/felreteve_M1_M2/kalib_chi_bgg.m -> t74_chi_bgg.csv (sav: 3% felarral
 *    0.064 / 0.057 / 0.053; a LEVKAM-tokeattetellel 0.062 / 0.065 / 0.056).
 *    A Fable-valasz M1 pontja; a lev_c, a felar es a csodrata Opten-merese
 *    meg hianyzik. 0 mellett a KALIB szimmetrikus 0.04 marad.
 *
 * 15. UZLETI BERUHAZAS (M2, 2026-11-18): -DBIZBER=0|1 (alap 0)
 *    FELRETEVE 2026-12-03: nem dolgozunk vele; lasd src/modell/felreteve_M1_M2/README.md
 *    A 2026-11-16-i Fable-valasz M2 pontja. A felarra (BGG) csak az uzleti
 *    (S11) beruhazas reagal; a nem uzleti toke (lakas, allami) ROGZITETT
 *    termelesi tenyezo. A toke jovedelemhanyada ketfele bomlik:
 *      zb_j = SIB*zeta_j   (uzleti toke, reagal a felarra)
 *      zf_j = zeta_j - zb_j (rogzitett tenyezo, arnyekara wz_j + z_j/rho_kz)
 *    A munka- es az importhanyad (1-zeta_j, aa_j) valtozatlan, a zeta_j
 *    parameter is (a sulyok belole szamolodnak).
 *      mc_j = zb_j*rk_j + (1-zb_j)*wz_j + zf_j*z_j/rho_kz - a
 *      z_j  = (rho_kz*zb_j*(rk_j - wz_j) + y_j - a)/(1-zf_j)
 *      y    = sc*c + si*(SIB*ii + (1-SIB)*NBC*c) + sg*g + sx*xx - sm*im
 *    (az y_d-ben ugyanigy a shd_i). A tokehozam valtozatlan:
 *    zb*G*delta/(SIB*si) = zeta*G*delta/si.
 *    -DSIB (alap 0.582): az S11 brutto allotoke-felhalmozasa az osszes
 *        beruhazas aranyaban, Eurostat nasa_10_nf_tr P51G S11 / nama_10_gdp
 *        P51G, HU 2017-2025 atlag (sav 0.540-0.612); a GDP aranyaban 14,7%.
 *    -DNBC (alap 0): a nem uzleti beruhazas ennyiszer koveti a fogyasztast
 *        (0 = exogen; 0.42 = a lakasberuhazas resze, Fable-erzekenyseg).
 *    BIZBER=0 mellett bitre a korabbi.
 *
 * 14. ALAPERTELMEZES (2026-11-16, csapatdontes): PRESET=2, SOVCSAT=2, KODJAV=1.
 *    A v12-vel bitre azonos regi alap: -DPRESET=0 -DSOVCSAT=1 -DKODJAV=0.
 *    -DKODJAV=0|1 (alap 1): harom kis javitas a 03_FABLE_JELENTES "apro" listajabol:
 *      (a) a nettovagyon-egyenletben a sajat toke biztonsagos hozama:
 *          + omega_nw*(r(-1) - infl)  [pontos alak: lev*ret - (lev-1)*r];
 *      (b) gam_nwx = omega_nw (nem omega_nw*beta): a kamat- es a felartag
 *          ugyanabban a log-egysegben van, a beta szorzonak nincs levezetese;
 *      (c) a pi_L arazasi sokkja eps_md (mint a pi_E-ben es a pi_D-ben), nem
 *          e_mx_ar. Determinisztikus futasban hatastalan.
 *    -DSOVCSAT=2: a szuveren felar csak a vallalati felarban hat, a rezsimek
 *          kozott kovetkezetesen (03_FABLE_JELENTES K1).
 *
 * 13. ELOBEALLITASOK: -DPRESET=0|1|2 (2026-11-16 ota alap 2; 0 = nincs; egyenkent felulirhato -D-vel
 *    csak a PRESET-ben nem szereplo kapcsolok)
 *    (2026-11-16 atnevezve: a 2-es a kozponti jelolt, az 1-es csak osszevetes)
 *    1 = osszevetes, regi alakok: SSKONZ=1 FISCK=1 KAPX=0.38 GAPHX=0.0031 GAPINF=0.00125 NWKAM=1
 *    2 = KOZPONTI JELOLT, Fable-konform (a 03_FABLE_JELENTES javitasaival): SSKONZ=1 FISCK=1
 *        KAPX=0.38 GAPHX=0.0031 GAPINF=0.00125 LEVKAM=1 DRULE=1 SBAR=1 NUB=0.0025
 *
 * A HOZZAFERESI FORMAHOZ nem kell uj kapcsolo: a v12 -DACCFORM=1 a B-forma.
 * A helyi kozponti beallitas: -DACCMUE=0.005 -DACCMUD=0.005 -DRHOACC=0.9673.
 *
 * ---------------------------------------------------------------------
 * ELOZMENY (a v12 fejlece, valtozatlanul):
 */
// 2026-11-16 (csapatdontes, MPT): az ALAPERTELMEZES a kozponti jelolt (PRESET=2),
// SOVCSAT=2 es a kodjavitasok (KODJAV=1). A v12-vel bitre azonos regi alap:
// -DPRESET=0 -DSOVCSAT=1 -DKODJAV=0.
@#ifndef PRESET
  @#define PRESET = 2
@#endif
@#ifndef SOVCSAT
  @#define SOVCSAT = 2
@#endif
@#ifndef KODJAV
  @#define KODJAV = 1
@#endif
// -DBIZBER (2026-11-18, M2, FELRETEVE): csak az uzleti beruhazas reagal a felarra (lasd fejlec 15.)
@#ifndef BIZBER
  @#define BIZBER = 0
@#endif
@#ifndef SIB
  @#define SIB = 0.582
@#endif
@#ifndef NBC
  @#define NBC = 0
@#endif
// -DCHIBGG (2026-11-18, M1, FELRETEVE): a chi_j a BGG-szerzodesbol (lasd fejlec 16.)
@#ifndef CHIBGG
  @#define CHIBGG = 0
@#endif
@#ifndef CHIE
  @#define CHIE = 0.0503
@#endif
@#ifndef CHID
  @#define CHID = 0.0448
@#endif
@#ifndef CHIL
  @#define CHIL = 0.0421
@#endif
@#if PRESET == 1 || PRESET == 2
  @#define SSKONZ = 1
  @#define FISCK = 1
  @#define KAPX = 0.38
  @#define GAPHX = 0.0031
  @#define GAPINF = 0.00125
@#endif
@#if PRESET == 1
  @#define NWKAM = 1
@#endif
@#if PRESET == 2
  @#define LEVKAM = 1
  @#define DRULE = 1
  @#define SBAR = 1
  @#define NUB = 0.0025
@#endif
@#if PRESET != 0 && PRESET != 1 && PRESET != 2
  @#error "A -DPRESET erteke 0 (nincs elobeallitas), 1 (osszevetes, regi alakok) vagy 2 (kozponti jelolt) lehet."
@#endif
/*
 * jv_dsge_v12.mod — 7. LEPCSO (v12): A FO CSAPAS (2026-11-07)
 * =====================================================================
 * A v11 masolata HAROM uj alapertelmezessel. 2026-11-07 ota EZ A FO
 * MODELL: minden tovabbi blokk (fiskalis, kulfoldi, adozasi) erre epul.
 * A v11 valtozatlanul megmarad (osszevetes, korabbi eredmenyek).
 * Forras: kulso reviewer, "A hitelhozzaferesi csatorna: a B, C es B+C
 * eredmenyei" (2026-11) es "Osszetetel-alapu hozzaferes" (2026-10-28).
 *
 * 1. HOZZAFERESI FORMA: -DACCFORM=0|1
 *    1 = B-forma, TOKEKOLTSEG-EK (ALAPERTELMEZES). A KKV-tipus tokejenek
 *        egy resze hitelhez juto cegeknel van (BGG-felar), a tobbi belso
 *        forrasbol, mu_j-vel dragabban. A tipus atlagos felara:
 *            efpA_j = chi_j*(q_j + k_j - nw_j) + tsov_j*sov + tbank_j*bank
 *            efp_j  = efpA_j - mu_acc_j*acc_j
 *            acc_j  = rho_acc*acc_j(-1) - lambda_acc_j*efpA_j
 *        A beruhazasi Euler-egyenletbol KIKERUL az omega_acc*acc tag: a
 *        hozzaferes csak a tokekoltsegen (ret -> q -> beruhazas) at hat. A
 *        hozzaferes a BGG-felarra (efpA) reagal, nem a teljesre, igy nincs
 *        azonnali, onerosito hurok. A nagyvallalatnak (L) nincs ek.
 *        -DACCMUE / -DACCMUD: mu_j, a korlatossag ara (negyedeves). Alap: a
 *        reviewer Opten-merese (t163k: E 0.0051, D 0.0116; medianok
 *        kulonbsege, agazati szures nelkul -- NALUNK NINCS REPRODUKALVA).
 *        Felso ertek: 0.0104 / 0.0188; a korabbi PDF-ertek 0.005.
 *    0 = A-forma (v09-v11): additiv omega_acc*acc tag a beruhazasi Eulerben,
 *        osszeveteshez. Az omega_acc csak itt letezik.
 *    A lambda_acc_j (2.0 / 2.5) es a rho_acc (0.85) mindket formaban a regi
 *    alapertek; a B-formaban az ACCSCALE/LAMSCALE csak a lambdat skalazza.
 *
 * 2. EXPORTEGYENLET: -DEXPJV=0|1
 *    1 = JV-forma (ALAPERTELMEZES): x_j = hx*x_j(-1) - mu_x*(p_j - rer) + u,
 *        az (1-hx) suly nelkul, ahogy a Jakab-Vilagi-modellben.
 *    0 = v09-v11: x_j = hx*x_j(-1) + (1-hx)*(-mu_x*(p_j - rer)) + u.
 *    -DFOREIGN=1 mellett az eta_ystar*ystar tag ugyanabban a zarojelben marad.
 *
 * 3. NETTOVAGYON-EGYENLET: -DNWFIX=0|1
 *    1 = JAVITOTT (ALAPERTELMEZES): az adossag utan a szuveren es a banki
 *        forraskoltseg-felar is levonodik:
 *            nw_j = omega_nw*(...) - gam_nwx*(lev_j - 1)*X_j(-1),
 *            X_j  = tsov_j*sov + tbank_j*bank,   gam_nwx = omega_nw*beta
 *        (gam_nwx a vallalkozok tulelesi rataja). Indok: az elvart hozamban
 *        (ret) benne van a szuveren es a banki felar, ami a bank
 *        forraskoltsege, nem a vallalkozo jovedelme. A regi egyenlet ezt a
 *        vallalkozo jovedelmekent konyvelte a teljes eszkozallomanyon, ezert
 *        az euro felarcsokkentese a nettovagyont csokkentette, es a
 *        felarcsokkenes nagy reszet visszavette (a v11 K-1 "fek"-je).
 *    0 = v09-v11: az adossag utan csak a kockazatmentes kamat vonodik le.
 *
 * NESTING: -DACCFORM=0 -DEXPJV=0 -DNWFIX=0 mellett BITRE a v11.
 * Futtato: futtato/check_v12.m (t68-t68c)
 *
 * ---------------------------------------------------------------------
 * ELOZMENY (v11 fejlece, valtozatlanul):
 * jv_dsge_v11.mod — 6. LEPCSO (v11): SPECIFIKACIOS JAVITASOK KAPCSOLOKKAL
 * =====================================================================
 * A v10 masolata, specifikacios kapcsolokkal.
 *
 * ALAPERTELMEZES (2026-10-07, Tomi dontese): a VEGLEGES PARAMETEREK es a
 * javasolt kulso zaras: KALIB=1, EXTCLOSE=1, SOVCSAT=1, HORIZON=400 (a 400
 * szamitasi horizont; kozolni legfeljebb 20-30 evet kozlunk). A regi
 * parameterekkel csak ezzel a zarassal van stabil megoldas (A27, t64).
 * A REGI, v10-zel bitre azonos valtozat:
 *     -DKALIB=0 -DEXTCLOSE=0 -DSOVCSAT=0 -DHORIZON=120
 * (a regi eredmenyeket reprodukalo futtatok erre rogzitettek: regi_v11_).
 * A v09 es a v10 a regi parameterekkel valtozatlan.
 *
 * W0b (2026-10-04): -DNWSPEC=0|1|2 -- a nettovagyon-egyenlet specifikacioja.
 *   0 = a v10 redukalt "BGG-lite" alakja (ALAPERTELMEZES)
 *   1 = KIBOVITETT BGG-LITE alak, FELTARO (2a review): a (C) tag AD HOC,
 *       kibocsatassal indexalt belepoforras, mikroalap es GE-lezaras nelkul.
 *       Tagok: (A) a sajat toke
 *       biztonsagos hozama, (B) a premium a teljes eszkozallomanyon,
 *       (C) vallalkozoi jovedelem / belepo transzfer, w^e_j = y_j
 *   2 = csak (A)+(B), osszevetesre (szintben allando vallalkozoi jovedelem)
 *   Levezetes: docs/terv/2026-10-04_v11_W0_nettovagyon_levezetes.md
 *   -DPINW=<x>: a steady-state premium (negyedeves, alap 0.005). A gam_nw es
 *   a wen_j NEM szabad parameter: az allandosult azonossagbol szamolodik.
 *
 * KULSO ZARAS (2026-10-07): -DEXTCLOSE=0|1|2 -- a netto kulfoldi pozicio
 *   (bstar) visszacsatolasa a hazai kamatra.
 *   0 = v10: euroban r = r_for + zsov*sov - nu_uni*bstar, nu_uni = 0.25
 *       (a lebego agi nu_b = 0.001 250-szerese)
 *   1 = kozos, gyenge adossag-rugalmassag: euroban is nu_b (aznapi bstar)
 *       (ALAPERTELMEZES 2026-10-07 ota)
 *   2 = mint 1, de mindket rezsimben az ELOZO idoszaki bstar(-1) hat
 *       (standard Schmitt-Grohe--Uribe-idozites)
 *   Indok: a friss GDP-sulyokkal (sm ~ 0.80) az euro-rezsim 15/13; a
 *   modusz-elemzes szerint a lassu ciklus a D-tipus beruhazas-q-toke-
 *   hozzaferes ciklusa, amelybe euroban a bstar -> r hurok belep.
 *   Futtato: futtato/sens_extclose_v11.m (t62-t62d)
 *
 * SZUVEREN FELAR CSATORNAJA (2026-10-07): -DSOVCSAT=0|1|2 -- hol hat a
 *   szuveren felar (sov) a hazai kamatra. A vallalati felarban (tsov_j*sov)
 *   MINDIG benne marad.
 *   0 = v10: az UIP-ben (lebego) es az euro-agi kamatszabalyban is zsov*sov
 *   1 = (ALAPERTELMEZES 2026-10-07 ota) euroban a hazai kamat a kozos kamat (+ zaras); a felar csak a
 *       lebego UIP-ben (arfolyam-kockazati premium) es a vallalati felarban
 *   2 = csak a vallalati felarban (sem UIP, sem kamatszabaly)
 *   Indok (F09): zsov*sov az euro-agi szabalyban rogzitett beta mellett
 *   tartosan bstar = zsov*sov/nu_uni kulso pozicio-eltolodast ad.
 *   Futtato: futtato/sens_sovcsat_v11.m (t63-t63c)
 *
 * FISKALIS BLOKK, 1. LEPES (2026-10-25): -DFISCAL=0|1 -- allamadossag,
 *   kamatkiadas, egyosszegu ado adossagszaballyal, lejarati szerkezet, es a
 *   kulfoldiek altal tartott adossag kamatanak bekotese a kulso pozicioba
 *   (tulajdonosi zaras).
 *   0 = KI (ALAPERTELMEZES; a mostani modellel BITRE AZONOS -- az uj
 *       valtozok, parameterek es egyenletek forditasi idoben ki sem kerulnek)
 *   1 = BE. Uj valtozok: rg rge bg tls pb intexp. Kapcsolok (csak FISCAL=1
 *       mellett hatnak): -DTHETAF (kulfoldi tulajdonosi arany, alap 0),
 *       -DPHIB (szabaly, 0.05), -DBBARG (adossag a negyedeves GDP
 *       egysegeben, 2.96), -DRGBAR (bruttó negyedeves kamat, 1.015),
 *       -DRHOM (lejarati szerkezet, 0 = egynegyedeves adossag).
 *   A hazai tulajdonu resz NYILVANTARTAS: az egyosszegu ado csak az
 *   optimalizalokat terheli (ricardoi), tehat THETAF=0 mellett minden regi
 *   valtozo palyaja valtozatlan. A gazdasagra csak a kulfoldi resz hat.
 *   Levezetes: fiskalis_blokk_levezetes_2026-10-25.docx (2. valtozat);
 *   brief: docs/terv/2026-10-25_fiskalis_blokk1_implementacios_brief.md
 *   Futtato: futtato/check_fiscal1_v11.m (t65-t65c)
 *
 * FISKALIS BLOKK, 2. LEPES (2026-10-26): -DPENS=0|1 -- nyugdijasok es
 *   transzfer (csak FISCAL=1 mellett). Harmadik haztartastipus a JV (76)
 *   szerint, FOGYASZTASI KIADASI sulyokkal: optimalizalok 1-om_no = 0.75,
 *   aktiv likviditaskorlatos om_no-om_p = 0.10, nyugdijas om_p = 0.15
 *   (nyugdijkiadas / haztartasi fogyasztas). A ber-Phillips-gorbe MRS-tagja
 *   a munkapiacon aktivak fogyasztasa (cl), nem az aggregalt c. A nyugdij
 *   a koltsegvetesben: s_tr = om_p*sc (nem onallo parameter).
 *   0 = KI (ALAPERTELMEZES; bitre azonos a FISCAL=1 modellel)
 *   1 = BE. -DOMP (0.15), -DOMPTOT (a nyugdijasok teljes sulya, alap = OMP;
 *       a nem nyugdijbol fedezett resz realerteken allando), -DKAPPAW (0 =
 *       arindexalas), -DPENSRULE=0|1 (0 = T: a nyugdijpalya kivulrol adott,
 *       az egyosszegu ado fizeti; 1 = P: az ado nem valtozik, a nyugdij
 *       alkalmazkodik az adossaghoz), -DSCENARIO=5 (nincs euro, csak egy
 *       tartos nyugdijemeles, -DETRP nagysagu, 16 negyedev alatt).
 *   FIGYELEM: a sulyok atrendezese nyugdijemeles nelkul is megvaltoztatja
 *   az eredmenyeket -- az alapertelmezes csapatdontes.
 *   Brief: docs/terv/2026-10-26_fiskalis_blokk2_implementacios_brief.md
 *   Futtato: futtato/check_pens_v11.m (t66-t66c)
 *
 * FISKALIS BLOKK, KONSZOLIDACIO (2026-10-29, Samu kerese): -DKONSZ=0|1 --
 *   kiadasoldali megszoritas a hianykriteriumhoz (csak FISCAL=1 mellett).
 *   0 = KI (ALAPERTELMEZES; bitre azonos a FISCAL=1 modellel)
 *   1 = BE. A kormanyzati fogyasztas tartosan a GDP -DKONSZD szazalekaval
 *       (alap 3.0) csokken, a bejelentestol -DKONSZN negyedev (alap 8) alatt
 *       linearisan felfutva: sg*g = -kons pontosan (eps_g = 0 mellett). A
 *       megtakaritast nem koltik el (g nem no vissza). -DSCENARIO=6: nincs
 *       euro, csak a konszolidacio (a ket hatas szetvalasztasahoz).
 *   Az adooldal itt ricardoi (egyosszegu ado), ezert a megszoritas reale
 *   koltsege CSAK a kiadascsokkentesen at jelenik meg; az adoszabaly
 *   (PHIB) es a lejarat (RHOM) csak a hiany- es adossagpalyat erinti.
 *   Futtato: futtato/check_konsz_v11.m (t67-t67c)
 *
 * ---------------------------------------------------------------------
 * ELOZMENY (v10 fejlece, valtozatlanul):
 * jv_dsge_v10_foreign.mod — 5. LEPCSO: KULFOLDI KERESLET/KAMAT CSATORNA
 *                           (ystar / r_for) A v09 HITELHOZZAFERESI MAGON
 * =====================================================================
 * ELOZMENY: Samu jelezte (2026-09-28), hogy a v09 nem oroklte az EAGLE-mag
 * (kkv_dsge_v07_access) kulfoldi kereslet/kamat csatornajat. Ket kulon
 * adversarial review-kor utan (lasd docs/terv/2026-09-28_ystar_rstar_
 * implementacios_terv.md, jovahagyva) ez a fajl VALOSITJA MEG a tervet.
 *
 * A v09-hez kepest EGYETLEN erdemi valtoztatas van: az uj -DFOREIGN=1
 * kapcsolo alatt megjelenik egy megfigyelt/exogen kulfoldi kereslet
 * (ystar) es kulfoldi kamat (r_for) allapot, es ezek bekotodnek az
 * exportkeresletbe, illetve a rezsimfuggo monetaris/UIP-blokkba.
 * -DFOREIGN=0 (ALAPERTELMEZES) MELLETT A MODELL FORDITASI IDOBEN
 * PONTOSAN A v09-et ADJA VISSZA -- minden korabbi eredmeny (t46-t55)
 * erintetlen marad, mert az uj valtozok/parameterek/egyenletek ilyenkor
 * ki sem keriilnek a modellbe.
 *
 * MI HIANYZOTT ES MIERT (a teljes diagnozis a tervben):
 *   - az EAGLE exportegyenlete `x_E = ystar + eta_x*rer - eps_ces*p_E`,
 *     a v09-e csak `x_E = hx*x_E(-1) + (1-hx)*(-mu_x*(p_E-rer)) + e_x_ar`
 *     -- nincs kulfoldi kereslet tag, csak sajat ar/rer es egy KOZOS
 *     (nem idioszinkratikus!) rezidualis exportkeresleti sokk (e_x_ar).
 *   - az EAGLE monetaris/UIP-blokkja mindket rezsimagon hasznalja
 *     `rstar`-t, a v09-bol ez a tag egyszeruen hianyzik mindket agon.
 *
 * MIT NEM OLD MEG EZ A FAJL (explicit korlatok, lasd terv 9. szakasz):
 *   - az e_x_ar es ystar egyuttes EMPIRIKUS azonosithatosaga nyitott --
 *     ez a bovites DETERMINISZTIKUS PERFECT-FORESIGHT forgatokonyvekhez
 *     jo, KULONOSEN ha a -DFOREIGN=1 forgatokonyvekben eps_x=0.
 *     Sztochasztikus becsleshez, vagy ha ystar- ES eps_x-sokkot egyszerre
 *     aktivalunk, az azonositas MEG NEM megfelelo;
 *   - a rho_ystar/rho_rfor kalibracio ERZEKENYSEGI RACS (0.40/0.625/0.85),
 *     NEM igazolt irodalmi ertek -- a tervben hivatkozott harom kulso
 *     forras (MNB WP 2008/9, ECB EAGLE WP1195, MNB WP 2013/1) meg nincs
 *     tenylegesen ellenorizve;
 *   - a szintpalya->innovacio konverziot (terv 8. szakasz) a hivo
 *     scriptnek kell elvegeznie, ez a .mod fajl csak az AR-folyamatot
 *     definialja;
 *   - -DFOREIGN=1 eseten a docs/regiszter/parameterek.csv es a smoke_test
 *     t54 ore MEG NINCS bovitve 94 parameterre -- ez implementacios
 *     kovetkezo lepes, lasd a terv 6. szakaszat.
 *
 * ====================================================================
 * MINDEN TOBBI (v09-bol valtozatlanul orokolve):
 * ====================================================================
 * Ezzel a JV-vonal MINDENT tud, amit a kkv_dsge_v07_access (Samu,
 * EAGLE-mag) -- de a magyar adaton BECSULT parametereken es a JV
 * gazdagabb (harominputos, import-intenzitast megkulonbozteto) termelesi
 * oldalan.
 *
 * ELOZMENY (a lepcsozetes terv):
 *   1. lepcso  jv_dsge_v06          szegmens-specifikus tokehozam   PF 18/18; BK nem merve
 *   2. lepcso  jv_dsge_v07_3type    harom tipus, kozos ar           PF 18/18; BK nem merve
 *   3. lepcso  jv_dsge_v08_3type_arak  tipusonkenti ar es kereslet  PF 18/18; BK nem merve
 *   4. lepcso  jv_dsge_v09_access   hitelhozzaferesi (extenziv) margo  OPTEN=0 agon 9/9 BK
 *   5. lepcso  jv_dsge_v10_foreign  kulfoldi kereslet/kamat csatorna  MEG NINCS futtatva/merve
 *
 * A FORDITAS: MIERT NEM MASOLHATO AT AZ EAGLE-BLOKK (beruhazas, v09 ota valtozatlan)
 * =====================================================================
 * Samu v07_access-eben (EAGLE-mag) a beruhazas Tobin-Q-bol adodik:
 *     q_j = phi_i*(i_j - k_j(-1) - omega_acc_j*acc_j)
 * atrendezve  i_j = k_j(-1) + q_j/phi_i + omega_acc_j*acc_j,
 * vagyis az acc KOZVETLENUL, ADDITIVAN emeli a beruhazast.
 *
 * A JV-ben viszont FORDITOTT a specifikacio: a beruhazas egy
 * kiigazitasi-koltseges EULER-EGYENLETBOL jon,
 *     i_j = 1/(1+beta)*i_j(-1) + beta/(1+beta)*i_j(+1)
 *           + 1/((1+beta)*psi_j)*q_j + e_i_ar
 * Az EAGLE-alak ide nem masolhato at. A GAZDASAGI TARTALMAT forditjuk le:
 * a jobb hozzaferes tobb beruhazast enged be ADOTT q mellett -- tehat az
 * acc a beruhazasi Euler ADDITIV forcing tagjakent lep be:
 *     ... + omega_acc_j*acc_j
 * A hozzaferesi allapot dinamikaja valtozatlanul Samu alakjaban:
 *     acc_j = rho_acc*acc_j(-1) - lambda_acc_j*efp_j
 * (a felar csokkenese javitja a hozzaferest), es a NAGYVALLALATNAK
 * NINCS acc-margoja -- ugyanugy, mint a v07_access-ben.
 *
 * FONTOS: mivel a specifikacio nem azonos, az ACCSCALE ertekei NEM
 * feleltethetok meg egy-az-egyben a v07_access ACCSCALE-jenek. A KUSZOB
 * (mekkora hozzaferesi reakcio kell a KKV-elonyhoz) ezert kulon
 * szamolando ezen a magon -- lasd sens_access_kuszob_v09.m.
 *
 * =====================================================================
 * MIT ORAKOL A v08-BOL (valtozatlanul)
 * =====================================================================
 * - harom tipus (E/D/L) sajat tokevel, tokehozammal, input-kompozittal,
 *   hatarkoltseggel, BGG-blokkal;
 * - tipusonkenti relativar, inflacio, Phillips-gorbe, hazai CES-kereslet
 *   es exportkereslet;
 * - a relativar-normalizacio (0 = sum wd_j*p_j), ami a v01-ben
 *   dokumentalt egyseggyokot kikeruli;
 * - -DSYM=1 szimmetria-teszt es -DSCENARIO=4 nulla-sokk kontroll.
 *
 * !! A v08 KORLATAI TOVABBRA IS ALLNAK !!
 * Az eps_ces (CES helyettesites a tipusok kozott) horgonyzatlan, es az
 * export-KKV kibocsatasanak elojele rajta fordul (~2.3-nal). Az access
 * bevezetese ezt NEM oldja meg -- ket kulon horgonyzatlan parameter lesz
 * (eps_ces es ACCSCALE), tehat a szektoralis eredmenyt KETTOS
 * kuszobformaban kell kozolni.
 *
 * Szcenariok: -DSCENARIO=1|2|3|4, -DTSCEN=1|2|3, -DACCSCALE=<0..150>,
 *             -DLAMSCALE=<x>, -DOMSCALE=<x>, -DEPSCES=<x>, -DSYM=1,
 *             -DNOVERT=1, -DNUUNI=<x>, -DOPTEN=0|1|2|3, -DRHOACC=<x>,
 *             -DDECOMP=0|1|2|3|4, -DDECOMPW=0|1
 *             -DCALIB26=0|1|2|3
 *             -DFOREIGN=0|1 (UJ), -DRHOYSTAR=<x>, -DRHORFOR=<x>,
 *             -DETAYSTAR=<x> (csak FOREIGN=1 mellett hatnak)
 * Futtatas:   stress_jv_access_v09.m, stress_opten_v09.m,
 *             sens_lam_om_v09.m (2D kuszobfelulet), dekomp_edl_v09.m
 *             (a fenti futtatok a v09-re epulnek; a v10/-DFOREIGN=1
 *             agra meg nincs kulon futtato -- lasd a terv 10. szakaszat)
 */

@#ifndef SCENARIO
  @#define SCENARIO = 1
@#endif
@#ifndef NOVERT
  @#define NOVERT = 0
@#endif
@#ifndef NUUNI
  @#define NUUNI = 0.25
@#endif
// -DHORIZON (v11, 2026-10-07): a perfect foresight horizont (alap 120 negyedev).
@#ifndef HORIZON
  @#define HORIZON = 400
@#endif
// -DKALIB (v11, 2026-10-07): a vegleges csapatkalibracio, lasd a parameterblokkot.
@#ifndef KALIB
  @#define KALIB = 1
@#endif
// -DSOVCSAT (v11, 2026-10-07): a szuveren felar csatornaja, lasd fejlec.
@#ifndef SOVCSAT
  @#define SOVCSAT = 1
@#endif
// -DEXTCLOSE (v11, 2026-10-07): a kulso zaras specifikacioja, lasd fejlec.
@#ifndef EXTCLOSE
  @#define EXTCLOSE = 1
@#endif
@#ifndef SKKV
  @#define SKKV = 0.05
@#endif
@#ifndef MUVERT
  @#define MUVERT = 0.50
@#endif
@#ifndef TSCEN
  @#define TSCEN = 3
@#endif
@#ifndef EPSCES
  @#define EPSCES = 6.0
@#endif
// -DACCSCALE=0 -> az access-csatorna KIKAPCSOLVA, a modell PONTOSAN a
// v08-at adja vissza (nesting-teszt). 100 = Samu baseline-janak megfelelo
// parameterertekek atvetele.
@#ifndef ACCSCALE
  @#define ACCSCALE = 100
@#endif
// --- -DLAMSCALE / -DOMSCALE: AZ ACCSCALE SZETBONTASA --------------------
// MIERT KELL (kulso biralat, 2026-08-21; korlatok-riport 1. teendo).
// Az ACCSCALE EGYETLEN szamkent KET kulon mechanizmust skalazott:
//     1. lepcso  felar -> hozzaferes        lambda_acc_j
//     2. lepcso  hozzaferes -> beruhazas    omega_acc_j
// A hosszu tavu beruhazasi hatas -omega*lambda/(1-rho_acc)*efp, tehat az
// ACCSCALE NEGYZETEVEL aranyos, nem a szintjevel. Kovetkezmeny: a kozolt
// "22.3-as kuszob" NEM egy rugalmassagon van, hanem KETTO SZORZATAN,
// ELORE ROGZITETT lambda:omega arany mellett -- es maga az arany
// (2.0:2.5 illetve 0.35:0.45) is atvett ertek a v07_access-bol. Igy a
// szam onmagaban nem interpretalhato.
//
// Ezert a ket lepcso kulon kapcsolot kap, es a kuszobot nem egy
// szamkent, hanem a (lambda, omega) sikon KETDIMENZIOS FELULETKENT
// kozoljuk (sens_lam_om_v09.m -> t52 / t52b).
//
// VISSZAFELE KOMPATIBILITAS: az alapertelmezes -1 = "nincs beallitva",
// ilyenkor MINDKETTO az ACCSCALE-t orokli, tehat minden korabbi futas
// (t44/t47/t48/t49/t51) valtozatlanul reprodukalodik. A sens_lam_om_v09.m
// (0) pontja ezt regresszios orkent le is meri.
@#ifndef LAMSCALE
  @#define LAMSCALE = -1
@#endif
@#ifndef OMSCALE
  @#define OMSCALE = -1
@#endif
@#if LAMSCALE < 0
  @#define LAMEFF = ACCSCALE
@#else
  @#define LAMEFF = LAMSCALE
@#endif
@#if OMSCALE < 0
  @#define OMEFF = ACCSCALE
@#else
  @#define OMEFF = OMSCALE
@#endif
// --- -DDECOMP: E/D/L DEKOMPOZICIOS SCAN ---------------------------------
// MIERT KELL (korlatok-riport 2. teendo / 7. szakasz).
// A harom tipus ELEVE kulonbozo technologiat kapott: a zeta_j es az aa_j
// a JV export-/hazai szektorabol van ATVIVE, nem becsulve. Ha az E es a D
// maskepp reagal, abban benne van az is, hogy mi adtunk nekik mas
// termelesi parametert. A referee elso kerdese ez lesz: "show me that
// your main conclusion is not an artifact of the E/D/L calibration."
//
// A kapcsolo egyszerre EGY heterogenitas-dimenziot hagy meg, a tobbit
// kozos ertekre allitja:
//   0 = KI (ALAPERTELMEZES; minden marad ugy, ahogy volt)
//   1 = A ag: CSAK phi_j (piaci orientacio) heterogen
//   2 = B ag: CSAK a penzugyi parameterek (chi, lev, psi, access)
//   3 = C ag: CSAK aa_j (import-intenzitas, a magyar dualis szerkezet)
//   4 = D ag: minden TECHNOLOGIAI parameter (zeta_j, aa_j) AZONOS; a
//             phi_j es a penzugyi heterogenitas marad -> a maradek
//
// ERTELMEZESI DONTES: mi legyen a "kozos ertek"? A -DDECOMPW=1
// (alapertelmezes) a MERETSULYOZOTT (om_j) atlagot hasznalja, mert az
// hagyja valtozatlanul az aggregalt technologiat -- igy a scan tisztan az
// ATRENDEZODES hatasat meri, nem egy szint-eltolodast. A -DDECOMPW=0 az
// egyszeru szamtani atlag: robusztussagi ellenproba, hogy a kovetkeztetes
// ne a semlegesites modjan mulljon.
//
// TECHNIKA: nem vezetunk be uj parametert (a regiszter 91 tetele igy
// valtozatlan marad). Az atlagot eloszor az EGYIK tipus parameterebe
// irjuk -- a jobb oldal ilyenkor meg vegig EREDETI ertekeket lat --,
// utana masoljuk a masik kettobe.
@#ifndef DECOMP
  @#define DECOMP = 0
@#endif
@#ifndef DECOMPW
  @#define DECOMPW = 1
@#endif
// --- -DCALIB26: A 2026-08-26-i PARAMETER-REVIEW KALIBRACIOJA -------------
// FORRAS: parameter_review_excel51_jv_uj_v2.md (kollega, 2026-08-26).
// A 91 parameterbol a review 91/91-et lefed, es a makro-azonossag
// (sc+si+sg+sx-sm) a "zarodo" definicioval pontosan 1,000 -- ezt kulon
// ellenoriztuk.
//
//   0 = KI (ALAPERTELMEZES; a jelenlegi kalibracio valtozatlan)
//   1 = TELJES javaslat (minden uj ertek, a zarodo friss makrosulyokkal)
//   2 = a teljes javaslat, DE a makrosuly-blokk (sc..sm, s_kkv, shd_*)
//       a REGIN marad -> izolalja a tobbi valtozas hatasat
//   3 = CSAK a makrosuly-blokk valtozik -> izolalja a nyitottsag-ugrast
//
// MIERT HAROM AG. A javaslat ket, egymastol fuggetlen dolgot csinal
// egyszerre: (a) atirja a szegmens-, technologiai es penzugyi
// parametereket, (b) a GDP-felhasznalasi sulyokat a "zarodo" friss
// (2015-2024) definiciora viszi, ami az sx-et 0.60 -> 0.83-ra, az sm-et
// 0.47 -> 0.80-ra emeli. Ez utobbi NEM parameterfinomitas, hanem a
// gazdasag nyitottsaganak megvaltoztatasa. Egyben futtatva nem lehetne
// megmondani, melyik mit csinalt.
//
// FIGYELMEZTETESEK, amiket a review maga is kimond (ezert nem
// alapertelmezes, hanem kapcsolo):
//  - zeta_j es aa_j ALSO KORLAT (halmozodasi torzitas), s_kkv FELSO
//    KORLAT. Itt a savok kozeperteke szerepel, ami NEM meres.
//  - phi_E = 0.821 KORKOROS: a >=50%-os exportkuszobbol kovetkezik.
//  - lev: a review sajat indoklasa 1.939/1.719-et ir, az ertekoszlop
//    1.762/2.200-at, es az E/D SORREND megfordul az A08 allitasunkhoz
//    kepest. Itt az ertekoszlopot vettuk at, de ez NYITOTT ellentmondas.
//  - tsov ~ 0: a "BUBOR-kontroll mellett eltunik" kollinearitasi
//    eredmeny, nem nulla strukturalis atgyuruzes bizonyiteka.
@#ifndef CALIB26
  @#define CALIB26 = 0
@#endif
// -DOPTEN: 13 tipus-parameter forrasa es egy leiro rho-erzekenysegi pont
// (s15_opten_kalibracio.m).
//   0 = atvett indulo ertekek a kkv_dsge_v07_access-bol (ALAPERTELMEZES,
//       hogy a korabbi eredmenyek valtozatlanul reprodukalhatok legyenek)
//   1 = Opten-panel, ALAP szegmensdefinicio (E = barmilyen pozitiv export,
//       azonos az s14 hozzaferesi szamaival)
//   2 = Opten-panel, KUSZOB25 definicio (E = export_arany >= 25%)
//   3 = CSAK a leiro 0.9673 rho-erzekenysegi pont, minden mas atvett indulo
//       marad. Ez NEM horgony: a 0->3 lepes a rho-felteves hatasa, a 3->1
//       lepes a sulyoke es a tokeattetele.
// A kapcsolo azert kell felulíras helyett, mert az om_j/shl_j sulyok a
// 10+ fos populacion BELULI reszesedesek (a mikrocegek nincsenek a
// panelben), tehat NEM cserelhetok le vita nelkul -- lasd a
// t46-os tabla (1) korlatjat.
@#ifndef OPTEN
  @#define OPTEN = 0
@#endif
// --- -DFOREIGN: KULFOLDI KERESLET/KAMAT CSATORNA (UJ, v10) --------------
// Lasd docs/terv/2026-09-28_ystar_rstar_implementacios_terv.md.
//   0 = KI (ALAPERTELMEZES; a v09-cel BITRE AZONOS modell -- a ystar/
//       r_for valtozok, az uj parameterek es a modositott egyenletek
//       forditasi idoben ki sem kerulnek a modellbe)
//   1 = BE; uj `ystar` (kulfoldi kereslet) es `r_for` (kulfoldi kamat)
//       exogen AR(1) allapot, bekotve az exportkeresletbe es a
//       rezsimfuggo monetaris/UIP-blokkba.
// --- -DNWSPEC: NETTOVAGYON-EGYENLET (v11 / W0b) --------------------------
@#ifndef NWSPEC
  @#define NWSPEC = 0
@#endif
@#ifndef PINW
  @#define PINW = 0.005
@#endif
// -DOMEGANW: a nettovagyon-perzisztencia (= BGG-tuleles * R). A v10 0.95-ot
// hasznal; a BGG/Christensen-Dib tulelesi rata 0.9728, ami ebben a
// jelolesben 0.9728/beta = 0.9826. Utolagos, de a W0-bol kovetkezo scan.
@#ifndef OMEGANW
  @#define OMEGANW = 0.95
@#endif
@#ifndef FOREIGN
  @#define FOREIGN = 0
@#endif
// -DRHOYSTAR / -DRHORFOR / -DETAYSTAR: csak FOREIGN=1 mellett hatnak.
// Alapertekuk 0.625 (=rho_x, a mar hasznalt exportkeresleti perzisztencia
// -- lasd terv D4/5. szakasz: ERZEKENYSEGI PONT, nem igazolt irodalmi
// ertek). Az ajanlott erzekenysegi racs: 0.40 / 0.625 / 0.85.
@#ifndef RHOYSTAR
  @#define RHOYSTAR = 0.625
@#endif
@#ifndef RHORFOR
  @#define RHORFOR = 0.625
@#endif
@#ifndef ETAYSTAR
  @#define ETAYSTAR = 1.0
@#endif
// -DFISCAL (v11, 2026-10-25): fiskalis blokk, 1. lepes -- lasd fejlec.
@#ifndef FISCAL
  @#define FISCAL = 0
@#endif
// -DTHETAF / -DPHIB / -DBBARG / -DRGBAR / -DRHOM: csak FISCAL=1 mellett hatnak.
@#ifndef THETAF
  @#define THETAF = 0
@#endif
@#ifndef PHIB
  @#define PHIB = 0.05
@#endif
@#ifndef BBARG
  @#define BBARG = 2.96
@#endif
@#ifndef RGBAR
  @#define RGBAR = 1.015
@#endif
@#ifndef RHOM
  @#define RHOM = 0
@#endif
// -DPENS (v11, 2026-10-26): fiskalis blokk, 2. lepes -- lasd fejlec.
@#ifndef PENS
  @#define PENS = 0
@#endif
@#if PENS >= 1 && FISCAL == 0
  @#error "A -DPENS=1 csak -DFISCAL=1 mellett hasznalhato (a nyugdij a koltsegvetesben van)."
@#endif
@#if SCENARIO == 5 && PENS == 0
  @#error "A -DSCENARIO=5 (nyugdijemeles) csak -DPENS=1 mellett hasznalhato."
@#endif
@#ifndef OMP
  @#define OMP = 0.15
@#endif
@#ifndef OMPTOT
  @#define OMPTOT = OMP
@#endif
@#ifndef KAPPAW
  @#define KAPPAW = 0
@#endif
@#ifndef PENSRULE
  @#define PENSRULE = 0
@#endif
@#ifndef ETRP
  @#define ETRP = 0.20
@#endif
// -DKONSZ (v11, 2026-10-29): kiadasoldali konszolidacio -- lasd fejlec.
@#ifndef KONSZ
  @#define KONSZ = 0
@#endif
@#if KONSZ >= 1 && FISCAL == 0
  @#error "A -DKONSZ=1 csak -DFISCAL=1 mellett hasznalhato (a hiany a koltsegvetesbol jon)."
@#endif
@#if SCENARIO == 6 && KONSZ == 0
  @#error "A -DSCENARIO=6 (csak konszolidacio) csak -DKONSZ=1 mellett hasznalhato."
@#endif
@#if SCENARIO == 5 && KONSZ >= 1
  @#error "A -DKONSZ=1 a -DSCENARIO=5-tel (nyugdijemeles) nincs kombinalva."
@#endif
// -DKONSZD: a tartos kiadascsokkentes a GDP szazalekaban; -DKONSZN: felfutas negyedevben.
@#ifndef KONSZD
  @#define KONSZD = 3.0
@#endif
@#ifndef KONSZN
  @#define KONSZN = 8
@#endif
// --- v12 (2026-11-07): a fo csapas kapcsoloi -- lasd fejlec ------------
@#ifndef ACCFORM
  @#define ACCFORM = 1
@#endif
@#ifndef ACCMUE
  @#define ACCMUE = 0.0051
@#endif
@#ifndef ACCMUD
  @#define ACCMUD = 0.0116
@#endif
@#ifndef EXPJV
  @#define EXPJV = 1
@#endif
@#ifndef NWFIX
  @#define NWFIX = 1
@#endif
// --- v13: kozos fiskalis blokk es mert kamatozo arany -- lasd fejlec -----
@#ifndef FISCK
  @#define FISCK = 0
@#endif
@#if FISCK == 1 && FISCAL >= 1
  @#error "A -DFISCK=1 (kozos blokk) es a -DFISCAL=1 (a v12 fiskalis blokkja) egyszerre nem kapcsolhato be."
@#endif
@#if FISCK == 1 && FOREIGN == 1
  @#error "A -DFISCK=1 a -DFOREIGN=1 aggal nincs levezetve (a devizaadossag hozamaban a kulfoldi kamat)."
@#endif
@#ifndef FISCPAUSE
  @#define FISCPAUSE = 0
@#endif
@#ifndef BBARK
  @#define BBARK = 2.7737
@#endif
@#ifndef FXSH
  @#define FXSH = 0.294
@#endif
@#ifndef THETAH
  @#define THETAH = 0.2227
@#endif
@#ifndef THETAX
  @#define THETAX = 0.968
@#endif
@#ifndef KAPX
  @#define KAPX = 0.25
@#endif
@#ifndef GAPHX
  @#define GAPHX = 0.00375
@#endif
@#ifndef GAPINF
  @#define GAPINF = 0.00125
@#endif
@#ifndef TAXRATIO
  @#define TAXRATIO = 0.344
@#endif
@#ifndef TAXCASH
  @#define TAXCASH = 0.25
@#endif
@#ifndef FELEZES
  @#define FELEZES = 20
@#endif
@#ifndef RHONH
  @#define RHONH = 0.918
@#endif
@#ifndef RHONX
  @#define RHONX = 0.972
@#endif
@#ifndef RHOMH
  @#define RHOMH = 0.918
@#endif
@#ifndef RHOMX
  @#define RHOMX = 0.972
@#endif
@#ifndef NWKAM
  @#define NWKAM = 0
@#endif
@#if NWKAM == 1 && NWFIX == 0
  @#error "A -DNWKAM=1 csak -DNWFIX=1 mellett hasznalhato (a javitott nettovagyon-egyenlet meretet allitja)."
@#endif
@#ifndef NWKE
  @#define NWKE = 0.5249
@#endif
@#ifndef SSKONZ
  @#define SSKONZ = 0
@#endif
@#ifndef ZETABAR
  @#define ZETABAR = 0.233
@#endif
@#ifndef IMPQ
  @#define IMPQ = -1
@#endif
@#ifndef SHLNORM
  @#define SHLNORM = 0
@#endif
@#ifndef HHB
  @#define HHB = 0
@#endif
@#ifndef OMB
  @#define OMB = 0.30
@#endif
@#ifndef OMNOB
  @#define OMNOB = 0.15
@#endif
@#ifndef XB
  @#define XB = 4.9
@#endif
@#ifndef RB
  @#define RB = 0.0176
@#endif
@#ifndef HHPB
  @#define HHPB = 0.5
@#endif
@#ifndef NUHH
  @#define NUHH = 0.0035
@#endif
@#ifndef RHOHH
  @#define RHOHH = 0.95
@#endif
@#ifndef TAXB
  @#define TAXB = 0.30
@#endif
@#ifndef HHSH
  @#define HHSH = 0.37
@#endif
@#ifndef RHODB
  @#define RHODB = 0.925
@#endif
@#ifndef KAPB
  @#define KAPB = 0.028
@#endif
@#ifndef SZOCHO
  @#define SZOCHO = 0
@#endif
@#ifndef SZD
  @#define SZD = 1
@#endif
@#ifndef WLC
  @#define WLC = -1
@#endif
@#if SZOCHO == 1 && FISCK == 0
  @#error "A -DSZOCHO=1 csak -DFISCK=1 mellett hasznalhato (a kozos blokk adossagszabalyat adja vissza)."
@#endif
@#if SZOCHO == 1
  @#define SZK = "(1-sz_debt)*"
@#else
  @#define SZK = ""
@#endif
@#ifndef SBAR
  @#define SBAR = 0
@#endif
@#ifndef SBE
  @#define SBE = 0.60
@#endif
@#ifndef SBD
  @#define SBD = 0.40
@#endif
@#ifndef SBL
  @#define SBL = 0.47
@#endif
@#if SBAR == 1
  @#define SBKE = "sb_E*("
  @#define SBKD = "sb_D*("
  @#define SBKL = "sb_L*("
  @#define SBKC = ")"
@#else
  @#define SBKE = ""
  @#define SBKD = ""
  @#define SBKL = ""
  @#define SBKC = ""
@#endif
@#ifndef SIGW
  @#define SIGW = -1
@#endif
@#ifndef NUB
  @#define NUB = -1
@#endif
@#ifndef EXPEL
  @#define EXPEL = -1
@#endif
@#if SIGW > 0
  @#define SIGWT = "sig_w"
@#else
  @#define SIGWT = "sigma"
@#endif
@#ifndef DRULE
  @#define DRULE = 0
@#endif
@#ifndef RHOT
  @#define RHOT = 0.5
@#endif
@#ifndef DRT
  @#define DRT = 1
@#endif
@#if DRULE == 1 && FISCK == 0
  @#error "A -DDRULE=1 csak -DFISCK=1 mellett hasznalhato (a kozos blokk adossagszabalyat csereli)."
@#endif
@#ifndef LEVKAM
  @#define LEVKAM = 0
@#endif
@#ifndef LVE
  @#define LVE = 0.3691
@#endif
@#ifndef LVD
  @#define LVD = 0.3937
@#endif
@#ifndef LVL
  @#define LVL = 0.3297
@#endif
@#if LEVKAM == 1 && NWKAM == 1
  @#error "A -DLEVKAM=1 es a -DNWKAM=1 egyutt kettos szukites lenne (a LEVKAM mar a kamatozo adossagra szamol)."
@#endif
@#if LEVKAM == 1 && NWSPEC != 0
  @#error "A -DLEVKAM=1 csak NWSPEC=0 mellett van levezetve."
@#endif
@#ifndef SWAPED
  @#define SWAPED = 0
@#endif
@#if HHB >= 1 && PENS >= 1
  @#error "A -DHHB=1 a -DPENS=1-gyel nincs levezetve (a fogyasztas aggregalasa mas)."
@#endif
@#ifndef NWKD
  @#define NWKD = 0.5192
@#endif
@#ifndef NWKL
  @#define NWKL = 0.5073
@#endif

var
    // haztartas es aggregatumok
    c_o c_no c ii k
    // arak, berek -- TIPUSONKENTI ar es inflacio (3. lepcso)
    w piw infl px
    p_E p_D p_L pi_E pi_D pi_L
    // tipusonkenti kereslet (3. lepcso)
    d_E d_D d_L x_E x_D x_L
    // hitelhozzaferesi allapot -- CSAK a KKV-tipusoknak (4. lepcso)
    acc_E acc_D
    // jószag-szintu mennyisegek es hatarkoltsegek
    y_d y_x mc_d mc_x_rel ll im xx y h_dx
    // kulgazdasag, monetaris
    r dep rer bstar
    // === E tipus: export-orientalt KKV ===
    k_E i_E q_E ret_E efp_E nw_E rk_E wz_E mc_E z_E l_E y_E
    // === D tipus: hazai orientacioju KKV ===
    k_D i_D q_D ret_D efp_D nw_D rk_D wz_D mc_D z_D l_D y_D
    // === L tipus: nagyvallalat ===
    k_L i_L q_L ret_L efp_L nw_L rk_L wz_L mc_L z_L l_L y_L
    // sokk-folyamatok
    a g e_c_ar e_x_ar e_w_ar e_i_ar e_pr_ar e_mx_ar
@#if FOREIGN == 1
    // --- kulfoldi kereslet/kamat (5. lepcso, UJ) ---
    ystar r_for
@#endif
@#if ACCFORM == 1
    // --- v12 B-forma: a BGG-felar a tokekoltseg-ek elott ---
    efpA_E efpA_D
@#endif
@#if FISCAL >= 1
    // --- fiskalis blokk, 1. lepes (v11, 2026-10-25) ---
    rg rge bg tls pb intexp
@#endif
@#if PENS >= 1
    // --- fiskalis blokk, 2. lepes: nyugdijasok (v11, 2026-10-26) ---
    c_p cl trp
@#endif
@#if FISCK == 1
    // --- v13: kozos fiskalis blokk ---
    rsh rsx rgh rgx rgeh rgex inth intx bg tax_auto tax_debt tls pb intexp bal
    dbg gvt gainf dtrf fsav ftrans rev_disc gdp_price bgy bgy_ratio fpay
@#endif
@#if SZOCHO == 1
    // --- v13: visszaadas szochon keresztul ---
    szw wf
@#endif
@#if HHB >= 1
    // --- v13: hitelfelvevo haztartas (puha hitelkorlat) ---
    c_b r_b rbe d_b inc_b
@#if FISCK == 1
    int_s
@#endif
@#endif
;

varexo
    sov bank uni
    eps_a eps_x eps_c eps_md eps_mx eps_w eps_i eps_q eps_r eps_pr eps_g
@#if FOREIGN == 1
    eps_ystar eps_rfor
@#endif
@#if PENS >= 1
    e_trp
@#endif
@#if KONSZ >= 1
    kons
@#endif
@#if FISCK == 1
    eurm tax_pause eps_revenue eps_ftrans debt_target
@#endif
;

parameters
    beta delta sigma habit fii
    rho_kz rho_z
    xi_p vth_p xi_x vth_x xi_w vth_w theta_w
    lam_p lam_x lam_w
    hx mu_x gam_i phi_pi nu_b nu_uni om_no
    eps_qw omega_nw
    // tipus-specifikus
    om_E om_D om_L phi_E phi_D phi_L
    zeta_E zeta_D zeta_L aa_E aa_D aa_L
    chi_E chi_D chi_L lev_E lev_D lev_L psi_E psi_D psi_L
    tsov_E tsov_D tsov_L tbank_E tbank_D tbank_L
    // szarmaztatott sulyok
    wd_E wd_D wd_L wx_E wx_D wx_L
    shl_E shl_D shl_L shm_E shm_D shm_L
    // aggregalt sulyok, zaras
    s_kkv mu_vert zsov zsov_eu zsov_uip eps_ces
    rho_acc lambda_acc_E lambda_acc_D
@#if ACCFORM == 0
    omega_acc_E omega_acc_D
@#endif
    sc si sg sx sm shd_c shd_i shd_g shd_v
    rho_a rho_x rho_c rho_w rho_i rho_pr rho_mx rho_g
@#if FOREIGN == 1
    rho_ystar rho_rfor eta_ystar
@#endif
@#if NWSPEC >= 1
    pi_nw gam_nw wen_E wen_D wen_L
@#endif
@#if FISCAL >= 1
    theta_f phi_b bbar_g rgbar rho_m
@#endif
@#if ACCFORM == 1
    mu_acc_E mu_acc_D
@#endif
@#if NWFIX == 1
    gam_nwx
@#endif
@#if PENS >= 1
    om_p om_pt kappa_w s_tr
@#endif
@#if FISCK == 1
    bbar_g bbar_h bbar_x fxsh rgbar pibar gambar pg qbar spbar phi_b
    rho_nh rho_nx rho_mh rho_mxg theta_h theta_x thbar
    kap_x gap_hx gap_inf tax_ratio tax_elasticity tax_cash rev_cash
@#endif
@#if NWKAM == 1
    nwk_E nwk_D nwk_L
@#endif
@#if SSKONZ == 1
    kz_ss ka_ss impq_ss
@#endif
@#if SHLNORM > 0
    shl_sum
@#endif
@#if HHB >= 1
    om_b x_b r_bss hhp_b nu_hh rho_hh tax_b hh_sh
@#if HHB == 2
    rho_db kap_b
@#endif
@#endif
@#if SZOCHO == 1
    sz_debt wlc
@#endif
@#if SBAR == 1
    sb_E sb_D sb_L
@#endif
@#if SIGW > 0
    sig_w
@#endif
@#if DRULE == 1
    rho_T
@#endif
@#if SWAPED == 1
    sw_tmp
@#endif
;

// --- JV-mag: VALTOZATLAN becsult ertekek (jv_dsge_v05/v06) --------------
beta = 0.99; delta = 0.025;
rho_kz = 0.80; rho_z = 0.50;
theta_w = 3.0; nu_b = 0.001; om_no = 0.25; fii = 2.0;
sigma = 1.814; habit = 0.646;
xi_p = 0.921; vth_p = 0.431;
xi_x = 0.810; vth_x = 0.494;
xi_w = 0.657; vth_w = 0.185;
mu_x = 0.534; hx = 0.507; gam_i = 0.761; phi_pi = 1.379;
lam_p = (1-xi_p)*(1-beta*xi_p)/xi_p;
lam_x = (1-xi_x)*(1-beta*xi_x)/xi_x;
lam_w = (1-xi_w)*(1-beta*xi_w)/(xi_w*(1+theta_w*fii));
eps_qw = 0.96; omega_nw = @{OMEGANW};   // -DOMEGANW (v11/W0b): alap 0.95; BGG gamma=0.9728 -> omega_nw = gamma/beta = 0.9826

// --- Tipus-sulyok es exportkitettseg ------------------------------------
// FORRAS: kkv_dsge_v07_access sy_* es phi_* parametere. FIGYELEM: ezek a
// SAJAT .mod-juk szerint is INDULO ertekek ("Ezek indulok: empirikus
// ujrakalibracio kell"), es a kalibracios tabla A-kategoriaja szerint az
// Opten-panelbol KOZVETLENUL szamolhatok. Amig az nem tortent meg, ezek
// atvett indulok -- a BK-teszt szempontjabol ez nem szamit, az eredmenyek
// ertelmezesenel viszont igen.
om_E = 0.18; om_D = 0.37; om_L = 0.45;
phi_E = 0.56; phi_D = 0.05; phi_L = 0.365;
// Munka-sulyok: a v07 sn_* foglalkoztatasi reszesedesei. ITT allitjuk be,
// nem lejjebb a szarmaztatott sulyoknal: korabban a -DSYM=1 shl-beallitasa
// (1/3, 1/3, 1/3) HOLT KOD volt, mert egy kesobbi sor felulirta. A
// szimmetria-teszt eredmenyet ez nem valtoztatta meg (a harom suly osszege
// mindket esetben 1, es szimmetriaban l_E==l_D==l_L), de a sorrend igy
// egyertelmu, es az -DOPTEN felulíras is ide tud kapcsolodni.
shl_E = 0.20; shl_D = 0.50; shl_L = 0.30;

// --- Termelesi parameterek tipusonkent ----------------------------------
// A JV ket szektorra ad erteket: zeta_d=0.17 / zeta_x=0.14 (tokehanyad) es
// a_d=0.80 / a_x=0.45 (munka aranya a munka+import kompozitban). Harom
// tipusra a piaci orientacio szerint kepezzuk le: E export-jellegu, D
// hazai-jellegu, L a ketto kozott (phi_L=0.365 miatt kozel felezo).
// Ez ATVITEL, nem becsles -- a 3. lepcsonel vagy az empirikus
// ujrakalibracionál pontositando.
zeta_E = 0.14; zeta_D = 0.17; zeta_L = 0.155;
aa_E   = 0.45; aa_D   = 0.80; aa_L   = 0.60;

// --- Penzugyi blokk (jv_dsge_v05/v06-bol, valtozatlan) -------------------
// E es D egyelore azonos KKV-parametereket kap (mint Samu v07-eben).
// A kalibracios tabla jelzi, hogy a lev_E = lev_D kenyszeritett egyenloseg
// az Opten-panelbol szetszamolhato.
chi_E = 0.06; chi_D = 0.06; chi_L = 0.02;
// -DCHISYM=<x>: SZIMMETRIKUS chi ERZEKENYSEGI KAPCSOLO (2026-10-04).
// Mindharom tipus chi-jet x-re allitja. A 3x-os aszimmetriat a regiszter
// visszavonta (V04), az alapag megis azt futtatja (K01) -- ez a kapcsolo
// azt meri, mennyit szamit. Kapcsolo nelkul a modell bitre az alapag; az
// alapertelmezes cserje csapatdontes. Futtato: sens_chi_szimm_kuszob_v09.m
@#ifndef CHISYM
  @#define CHISYM = -1
@#endif
@#if CHISYM > 0
chi_E = @{CHISYM}; chi_D = @{CHISYM}; chi_L = @{CHISYM};
@#endif
lev_E = 1.6;  lev_D = 1.6;  lev_L = 1.85;
psi_E = 8.0;  psi_D = 8.0;  psi_L = 13.0;

// --- -DOPTEN: EMPIRIKUS UJRAKALIBRACIO + RHO-ERZEKENYSEG -----------------
// Forras: src/s15_opten_kalibracio.m -> output/tables/t46_opten_kalibracio.csv
// Panel: 148 225 ceg-ev, 37 805 ceg, 2021-2024, 10+ fos cegek.
// A delta szegmensfuggetlen kalibracio; a rho_acc szinten kozos, de
// horgonyzatlan erzekenysegi felteves. A sajat helyukon vannak felulirva
// (delta itt, rho_acc a penzugyi blokk vegen).
//
// AMIT AZ ADAT MEGERSIT:
//   phi_L = 0.3649 vs a jelenlegi 0.365 -- gyakorlatilag azonos, tehat az
//     atvett ertek MAR EBBOL A PANELBOL szarmazhatott (fuggetlen proba).
//   delta = 0.0242 negyedeves vs a jelenlegi 0.0250 -- 3%-on belul.
// AMIT AZ ADAT MEGCAFOL:
//   lev_E = lev_D KENYSZERITETT EGYENLOSEG NEM ALL: 1.939 vs 1.719, azaz
//     az exportalo KKV TOKEATTETELESEBB, mint a hazai. Az iranyt a masik
//     merteke (kotelezettsegek/eszkozok -> 1.684 vs 1.579) is megerositi,
//     a SZINT viszont mero-fuggo -- ezert a szintre nem, csak az IRANYRA
//     hivatkozzunk.
// LEIRO RHO-ERZEKENYSEGI PONT (NEM KALIBRACIO):
//   A 0.9673 cegszintu hitelstatusz-perzisztencia mechanikusan ~4.5-szeresere
//   emeli a hosszu tavu access-szorzot 0.85-hoz kepest. A cegek 92.4%-a negy
//   ev alatt egyszer sem valtott, igy ez foleg allando heterogenitast tukroz;
//   nem dinamikus szegmens-rho-becsles es nem also korlat. Lasd t47.
@#if OPTEN == 1
// ALAP szegmensdefinicio (E = barmilyen pozitiv export; azonos az s14-gyel)
om_E = 0.2555; om_D = 0.1844; om_L = 0.5601;
shl_E = 0.1566; shl_D = 0.3775; shl_L = 0.4659;
// FIGYELEM: phi_D = 0 ebben a definicioban DEFINICIO SZERINTI nulla (a D
// szegmens epp a nem-exportalo cegeke), nem meres. Emiatt wx_D = 0 -- az
// x_D valtozot a sajat exportkereslet-egyenlete tovabbra is meghatarozza,
// csak az aggregatumokba nem szamit bele. Ha ez zavaro, hasznald az
// -DOPTEN=2-t, ahol a D szegmens kis exportot is tartalmaz.
phi_E = 0.3757; phi_D = 0.0000; phi_L = 0.3649;
lev_E = 1.9385; lev_D = 1.7185; lev_L = 2.3374;
delta = 0.0242;
@#endif
@#if OPTEN == 2
// KUSZOB25 (E = export_arany >= 25%): kozelebb all a modell "export-
// orientalt KKV" fogalmahoz, es a phi_D itt ertelmes szam.
om_E = 0.1287; om_D = 0.3112; om_L = 0.5601;
shl_E = 0.0749; shl_D = 0.4592; shl_L = 0.4659;
phi_E = 0.6911; phi_D = 0.0227; phi_L = 0.3649;
lev_E = 1.9314; lev_D = 1.7351; lev_L = 2.3374;
delta = 0.0242;
@#endif

// -DSYM=1: SZIMMETRIA-TESZT. Minden tipus-specifikus parametert azonosra
// allit. Ekkor a harom tipusnak DEFINICIO SZERINT azonosan kell viselkednie
// (y_E == y_D == y_L, es a v08-ban p_E == p_D == p_L == 0). Ha nem igy van,
// a szerkezetben hiba van -- ez fuggetlen ellenorzes a BK-teszt mellett.
@#ifndef SYM
  @#define SYM = 0
@#endif
@#if SYM == 1
phi_E = 0.30; phi_D = 0.30; phi_L = 0.30;
zeta_E = 0.155; zeta_D = 0.155; zeta_L = 0.155;
aa_E = 0.60; aa_D = 0.60; aa_L = 0.60;
chi_E = 0.04; chi_D = 0.04; chi_L = 0.04;
lev_E = 1.7; lev_D = 1.7; lev_L = 1.7;
psi_E = 10.5; psi_D = 10.5; psi_L = 10.5;
om_E = 1/3; om_D = 1/3; om_L = 1/3;
shl_E = 1/3; shl_D = 1/3; shl_L = 1/3;
tsov_E = 0.175; tsov_D = 0.175; tsov_L = 0.175;
tbank_E = 0.45; tbank_D = 0.45; tbank_L = 0.45;
@#endif

// --- -DCALIB26 (A blokk): tipus-, technologiai es penzugyi parameterek ---
// Itt all, mert minden erintett parameter mar megkapta az alapertelmezett
// erteket, de a szarmaztatott sulyok (wd/wx/shm) meg nem keszultek el --
// azok igy automatikusan az UJ om_j/phi_j/aa_j ertekekbol allnak elo.
@#if CALIB26 == 1 || CALIB26 == 2
delta = 0.0242;          // Opten 2017-2024; a regi 0.025-hoz nagyon kozel
om_no = 0.160;           // HFCS-viselkedesi proxy (regi: 0.25 survey-feltevés)
// szegmenssulyok -- Opten hosszu panel 2017-2024. Az om_j nyers osszege
// 0.999, ezert 1-re normalizaljuk (a modell sulyozott atlagai ezt varjak).
om_E = 0.077/0.999; om_D = 0.348/0.999; om_L = 0.574/0.999;
// FIGYELEM: phi_E = 0.821 KORKOROS (a >=50%-os exportkuszobbol kovetkezik).
phi_E = 0.821; phi_D = 0.056; phi_L = 0.331;
shl_E = 0.055; shl_D = 0.491; shl_L = 0.454;
// technologia -- a review sávjainak KOZEPERTEKE; a savok ALSO KORLATOK.
zeta_E = 0.059; zeta_D = 0.095; zeta_L = 0.0915;
aa_E   = 0.2015; aa_D = 0.3095; aa_L = 0.2095;
// penzugyi blokk. A chi nem valtozik (nincs magyar meres, csak irodalmi racs).
psi_E = 11.83; psi_D = 11.18; psi_L = 13.00;
// FIGYELEM: itt az E/D sorrend MEGFORDUL az A08 allitasunkhoz kepest.
lev_E = 1.762; lev_D = 2.200; lev_L = 2.882;
@#endif

// --- -DKALIB=1 (v11, 2026-10-07): VEGLEGES CSAPATKALIBRACIO (A blokk) -----
// Forras: parameterek_szamolasa.xlsx, "Ki szamolja?" oszlop. A Tomihoz rendelt
// 37 parameternel Tomi 50%-os exportkuszobu, 2017-2025-os Opten-szamitasai
// (docs/terv/2026-09-24_tomi_*_JAVITVA.docx); a tobbinel az elso helyen
// megnevezett felelos (Samu vagy Evi) erteke. Ahol a forras szerint az ertek
// "marad" vagy nyitott, az alapertek marad: omega_nw, tsov/tbank (TSCEN),
// zsov, nu_uni, rho_acc (0.85), lambda_acc, omega_acc, s_kkv, mu_vert,
// eps_ces, om_no, fii, theta_w, rho_kz, rho_z. 2026-10-07 ota ALAPERTELMEZES.
// A KALIB a CHISYM-et felulirja (chi = 0.04).
@#if KALIB == 1
om_E = 0.0825; om_D = 0.3815; om_L = 0.5361;     // Tomi (50%)
phi_E = 0.803; phi_D = 0.0475; phi_L = 0.4849;  // Evi, Evi, Tomi (50%)
shl_E = 0.0607; shl_D = 0.561; shl_L = 0.4495;  // Tomi, Samu, Tomi -- OSSZEG 1.0712, NEM 1 (!)
zeta_E = 0.071; zeta_D = 0.116; zeta_L = 0.087; // Evi, Samu, Evi
aa_E = 0.1183; aa_D = 0.1447; aa_L = 0.1388;    // Tomi (50%, osszevont "fo" valtozat)
chi_E = 0.04; chi_D = 0.04; chi_L = 0.04;       // Tomi: szimmetrikus javaslat (K01)
psi_E = 8.0; psi_D = 8.43; psi_L = 13.0;        // Tomi (marad), Evi, Tomi (JV)
lev_E = 1.8531; lev_D = 1.7389; lev_L = 2.2486; // Tomi (50%) (K02)
@#endif

// --- -DDECOMP: A HETEROGENITAS-DIMENZIOK SZETVALASZTASA ------------------
// Itt all, mert (a) minden tipus-specifikus parameter mar megkapta a
// vegleges erteket (alap -> OPTEN -> SYM), es (b) a szarmaztatott sulyok
// (wd_j / wx_j / shm_j) MEG NEM keszultek el -- azok igy automatikusan a
// dekomponalt phi_j / aa_j ertekekbol allnak elo, tehat a modell belsoleg
// konzisztens marad. Az access-parametereket (lambda_acc, omega_acc) a
// sajat helyukon, a fajl vegen kezeljuk.
@#if DECOMP > 0
@#if DECOMPW == 1
@#define AVG3_PHI  = "om_E*phi_E + om_D*phi_D + om_L*phi_L"
@#define AVG3_ZETA = "om_E*zeta_E + om_D*zeta_D + om_L*zeta_L"
@#define AVG3_AA   = "om_E*aa_E + om_D*aa_D + om_L*aa_L"
@#define AVG3_CHI  = "om_E*chi_E + om_D*chi_D + om_L*chi_L"
@#define AVG3_LEV  = "om_E*lev_E + om_D*lev_D + om_L*lev_L"
@#define AVG3_PSI  = "om_E*psi_E + om_D*psi_D + om_L*psi_L"
@#else
@#define AVG3_PHI  = "(phi_E + phi_D + phi_L)/3"
@#define AVG3_ZETA = "(zeta_E + zeta_D + zeta_L)/3"
@#define AVG3_AA   = "(aa_E + aa_D + aa_L)/3"
@#define AVG3_CHI  = "(chi_E + chi_D + chi_L)/3"
@#define AVG3_LEV  = "(lev_E + lev_D + lev_L)/3"
@#define AVG3_PSI  = "(psi_E + psi_D + psi_L)/3"
@#endif

// zeta_j (tokehanyad): MINDEN agon kozos. Az 1/2/3 agban azert, mert nem
// az a vizsgalt dimenzio; a 4. agban azert, mert epp az a lenyeg.
zeta_L = @{AVG3_ZETA}; zeta_E = zeta_L; zeta_D = zeta_L;

@#if DECOMP == 1 || DECOMP == 2 || DECOMP == 4
// aa_j: kozos. A C agban (3) EZ az egyetlen, ami heterogen marad.
aa_L = @{AVG3_AA}; aa_E = aa_L; aa_D = aa_L;
@#endif

@#if DECOMP == 2 || DECOMP == 3
// phi_j: kozos. Az A agban (1) EZ marad egyedul heterogen; a D agban (4)
// szandekosan marad heterogen, mert nem technologiai parameter.
phi_L = @{AVG3_PHI}; phi_E = phi_L; phi_D = phi_L;
@#endif

@#if DECOMP == 1 || DECOMP == 3
// penzugyi blokk: kozos. A B (2) es a D (4) agban marad heterogen.
chi_L = @{AVG3_CHI}; chi_E = chi_L; chi_D = chi_L;
lev_L = @{AVG3_LEV}; lev_E = lev_L; lev_D = lev_L;
psi_L = @{AVG3_PSI}; psi_E = psi_L; psi_D = psi_L;
@#endif
@#endif

// --- SZARMAZTATOTT sulyok (nem szabad parameterek) ----------------------
// A hazai jószag hatarkoltsege a tipusok mc_j-jenek sulyozott atlaga, a
// HAZAI ertekesitesi sulyokkal; az export jószage az EXPORT sulyokkal.
wd_E = om_E*(1-phi_E)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wd_D = om_D*(1-phi_D)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wd_L = om_L*(1-phi_L)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wx_E = om_E*phi_E/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
wx_D = om_D*phi_D/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
wx_L = om_L*phi_L/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
// KONZISZTENCIA: wx_E/wx_D/wx_L = 0.356 / 0.065 / 0.579, ami PONTOSAN a
// kkv_dsge_v07_access sx_E/sx_D/sx_L erteke. Ket fuggetlen uton ugyanaz.

// (Munka-sulyok: feljebb, a tipus-sulyoknal -- lasd az ottani indoklast.)
// Import-sulyok: az import-intenzitassal (1-aa_j) sulyozott meretaranyok.
shm_E = om_E*(1-aa_E)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
shm_D = om_D*(1-aa_D)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
shm_L = om_L*(1-aa_L)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));

// --- Vertikalis link (v04/v05/v06, valtozatlan forma) -------------------
// FIGYELEM: az s_kkv IO-alapu kalibracioja NEM ALL (lasd
// docs/FIGYELMEZTETES_io_tabla_gyanus.md). Itt a BK-teszt szempontjabol
// lenyegtelen, de az eredmenyek ertelmezesenel jelolni kell. A -DNOVERT=1
// ellenprobával kikapcsolhato.
@#if NOVERT == 1
s_kkv = 0.0001; mu_vert = 0.0001;
@#else
s_kkv = @{SKKV}; mu_vert = @{MUVERT};
@#endif

// --- Kereslet-sulyok, zaras (jv_dsge_v06-bol valtozatlan) ---------------
sc = 0.54; si = 0.23; sg = 0.10; sx = 0.60; sm = 0.47;
shd_v = s_kkv * 0.60;
shd_c = 0.55*(1-shd_v)/0.82; shd_i = 0.15*(1-shd_v)/0.82;
shd_g = 0.12*(1-shd_v)/0.82;
@#if CALIB26 == 1 || CALIB26 == 3
// --- -DCALIB26 (B blokk): ZARODO friss GDP-felhasznalasi sulyok ---------
// Eurostat/KSH nama_10_gdp, 2015-2024, zarodo definicioval:
//   sc = P31_S14_S15/B1GQ, si = P5G/B1GQ, sg = P3_S13/B1GQ,
//   sx = P6/B1GQ, sm = P7/B1GQ.  Ellenorizve: sc+si+sg+sx-sm = 1.000.
// ⚠ EZ NEM FINOMHANGOLAS: az sx 0.60 -> 0.83, az sm 0.47 -> 0.80.
// A gazdasag nyitottsaga ugrik meg, ami a realarfolyam-csatornat
// erdemben atirja. Ezert kulon (CALIB26=3) is futtathato.
sc = 0.497; si = 0.267; sg = 0.203; sx = 0.829; sm = 0.796;
@#if NOVERT == 0
// ⚠ s_kkv = 0.363 a review szerint FELSO KORLAT (forditott halmozodas),
// es az IO-alapu elodjet a V02 allitasunk visszavonta. A shd_v ettol
// 0.030 -> 0.218, azaz a vertikalis blokk sulya kb. HETSZERESERE no.
s_kkv = 0.363; mu_vert = 0.55;
@#endif
// A shd_* NEM maradhat a regi 0.55/0.15/0.12/0.82 aranyokon, ha a
// makrosulyok frissultek -- kulonben a hazai kereslet osszetetele es a
// GDP-azonossag ketfele forrasbol jonne. A review helyesen jelzi ezt.
shd_v = s_kkv * 0.60;
shd_c = sc/(sc+si+sg) * (1-shd_v);
shd_i = si/(sc+si+sg) * (1-shd_v);
shd_g = sg/(sc+si+sg) * (1-shd_v);
@#endif
// --- -DKALIB=1 (B blokk): GDP-felhasznalasi sulyok (Samu, 2015-2024) -------
// Az shd_* ugyanabbol a forrasbol, kulonben a hazai kereslet osszetetele es a
// GDP-azonossag ketfele forrasbol jonne.
@#if KALIB == 1
sc = 0.497; si = 0.267; sg = 0.203; sx = 0.829; sm = 0.796;
shd_v = s_kkv * 0.60;
shd_c = sc/(sc+si+sg) * (1-shd_v);
shd_i = si/(sc+si+sg) * (1-shd_v);
shd_g = sg/(sc+si+sg) * (1-shd_v);
@#endif
// --- v13: -DSSKONZ=1 konzisztens allandosult allapot -- lasd fejlec ------
// Itt all, mert a zeta_j, aa_j es a makrosulyok (sc..sm) mar veglegesek.
@#if SSKONZ == 1
kz_ss  = @{ZETABAR}*(om_E+om_D+om_L)/(om_E*zeta_E + om_D*zeta_D + om_L*zeta_L);
zeta_E = kz_ss*zeta_E; zeta_D = kz_ss*zeta_D; zeta_L = kz_ss*zeta_L;
@#if IMPQ > 0
impq_ss = @{IMPQ};
@#else
impq_ss = sm/(sc+si+sg+sx);
@#endif
ka_ss  = (om_E*(1-zeta_E) + om_D*(1-zeta_D) + om_L*(1-zeta_L) - impq_ss*(om_E+om_D+om_L))
         /(om_E*(1-zeta_E)*aa_E + om_D*(1-zeta_D)*aa_D + om_L*(1-zeta_L)*aa_L);
aa_E = ka_ss*aa_E; aa_D = ka_ss*aa_D; aa_L = ka_ss*aa_L;
shm_E = om_E*(1-aa_E)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
shm_D = om_D*(1-aa_D)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
shm_L = om_L*(1-aa_L)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
@#endif
// --- v13: -DSHLNORM a munkasulyok osszege -- lasd fejlec -----------------
@#if SHLNORM == 1
shl_sum = shl_E + shl_D + shl_L;
shl_E = shl_E/shl_sum; shl_D = shl_D/shl_sum; shl_L = shl_L/shl_sum;
@#elseif SHLNORM == 2
shl_sum = om_E*(1-zeta_E)*aa_E + om_D*(1-zeta_D)*aa_D + om_L*(1-zeta_L)*aa_L;
shl_E = om_E*(1-zeta_E)*aa_E/shl_sum; shl_D = om_D*(1-zeta_D)*aa_D/shl_sum; shl_L = om_L*(1-zeta_L)*aa_L/shl_sum;
@#endif

// --- Premium-transzmisszio ----------------------------------------------
// TSCEN=3 (semleges) az ALAPERTELMEZES, mert a t_S>t_L feltevés nem
// azonosithato az adatbol (docs/FIGYELMEZTETES_fo_allitas.md). E es D
// azonos KKV-suly, mint Samu v07-eben.
@#if TSCEN == 1
tsov_E = 0.25; tsov_D = 0.25; tsov_L = 0.10;
tbank_E = 0.60; tbank_D = 0.60; tbank_L = 0.30;
@#elseif TSCEN == 2
tsov_E = 0.10; tsov_D = 0.10; tsov_L = 0.25;
tbank_E = 0.30; tbank_D = 0.30; tbank_L = 0.60;
@#else
tsov_E = 0.175; tsov_D = 0.175; tsov_L = 0.175;
tbank_E = 0.45; tbank_D = 0.45; tbank_L = 0.45;
@#endif
@#if CALIB26 == 1 || CALIB26 == 2
// --- -DCALIB26 (C blokk): premium-transzmisszio -------------------------
// ⚠ tsov ~ 0: a review "BUBOR-kontroll mellett eltunik" eredmenye
// KOLLINEARITASI muvertek -- a BUBOR maga is egyutt mozog a szuveren
// kockazattal --, nem a nulla strukturalis atgyuruzes bizonyiteka.
// Ha ez all, az F05 (a hatas gyakorlatilag teljesen a szuveren csatornan
// megy) alapjat veszi ki. A 0.025 a 0.00-0.05 racs kozeppontja.
tsov_E = 0.025; tsov_D = 0.025; tsov_L = 0.025;
// tbank: a nagyvallalati atgyuruzes MAGASABB -- ez egybevag az A16/F06
// sajat meresunkkel. A tbank_L = 1.05 > 1 tulcsordulast jelent.
tbank_E = 0.85; tbank_D = 0.85; tbank_L = 1.05;
@#endif
zsov = 0.5;
eps_ces = @{EPSCES};
// --- Hitelhozzaferesi margo (Samu v07_access ertekei, ACCSCALE-lel skalazva)
// FIGYELEM: HORGONYZATLAN. Az s14 szerint magyar 2021-24 adatbol NEM is
// horgonyozhato (a tamogatott programok kiiktattak a kamatciklust a
// KKV-hozzaferesbol). Kuszobformaban kozlendo.
rho_acc = 0.85;
// -DOPTEN>=1: az Opten-panel van_hitel atmenet-matrixabol szamolt LEIRO
// cegszintu statusz-perzisztencia. A pooled mutato rho_eves = p11-p01 =
// 0.8754 (n = 110 350 ceg-ev par), negyedevesen 0.8754^(1/4) = 0.9673.
// A cegek 92.4%-a negy ev alatt egyszer sem valtott, ezert a magas mutato
// foleg allando cegheterogenitast tukroz. NEM a modell dinamikus,
// SZEGMENS-szintu rho_acc parameterenek becslese, es NEM also korlat.
// A rho_acc tovabbra is horgonyzatlan; a 0.9673 csak erzekenysegi pont.
@#if OPTEN >= 1
rho_acc = 0.9673;
@#endif
// -DRHOACC=<x>: a rho_acc kozvetlen felulirasa (minden mas valtozatlan).
// AZERT KELL, mert a hosszu tavu access-hatas 1/(1-rho_acc)-kal aranyos,
// ami rho -> 1 kozeleben ROBBAN: 0.85 -> 6.7x, 0.95 -> 20x, 0.98 -> 50x.
// Horgony nelkul a teljes tartomanyt scanben kell kozolni (t49).
@#ifndef RHOACC
  @#define RHOACC = -1
@#endif
@#if RHOACC > 0
rho_acc = @{RHOACC};
@#endif
// A ket lepcso KULON skalazhato (-DLAMSCALE / -DOMSCALE). Ha egyiket sem
// adjuk meg, mindketto az ACCSCALE-t orokli -> bitre azonos a korabbival.
lambda_acc_E = 2.0*(@{LAMEFF}/100); lambda_acc_D = 2.5*(@{LAMEFF}/100);
@#if ACCFORM == 0
omega_acc_E  = 0.35*(@{OMEFF}/100); omega_acc_D = 0.45*(@{OMEFF}/100);
@#endif
@#if DECOMP == 1 || DECOMP == 3
// A / C ag: a penzugyi heterogenitast az ACCESS-bol is ki kell venni,
// kulonben az ag nem tiszta. FIGYELEM: ez CSAK az E-D kulonbseget tunteti
// el (2.0 vs 2.5, illetve 0.35 vs 0.45). A nagyvallalatnak DEFINICIO
// SZERINT nincs acc-egyenlete (omega_acc_L = 0), es azt ez a kapcsolo NEM
// semlegesiti -- az kulon teendo (korlatok-riport 4. pont).
@#if DECOMPW == 1
lambda_acc_D = (om_E*lambda_acc_E + om_D*lambda_acc_D)/(om_E+om_D);
@#if ACCFORM == 0
omega_acc_D  = (om_E*omega_acc_E  + om_D*omega_acc_D )/(om_E+om_D);
@#endif
@#else
lambda_acc_D = (lambda_acc_E + lambda_acc_D)/2;
@#if ACCFORM == 0
omega_acc_D  = (omega_acc_E  + omega_acc_D )/2;
@#endif
@#endif
lambda_acc_E = lambda_acc_D;
@#if ACCFORM == 0
omega_acc_E  = omega_acc_D;
@#endif
@#endif
nu_uni = @{NUUNI};
@#if EXTCLOSE >= 1
nu_uni = nu_b;   // -DEXTCLOSE>=1: kozos, gyenge adossag-rugalmassag mindket rezsimben
@#endif
// -DSOVCSAT: a szuveren felar sulya az euro-agi kamatszabalyban es az UIP-ben
zsov_eu = zsov; zsov_uip = zsov;
@#if SOVCSAT >= 1
zsov_eu = 0;
@#endif
@#if SOVCSAT == 2
zsov_uip = 0;
@#endif
// --- -DNWSPEC (v11 / W0b): a teljes nettovagyon-egyenlet parameterei -----
// Itt all, mert minden lev_j-feluliras (OPTEN/SYM/CALIB26/DECOMP) mar lefutott.
// gam_nw = a BGG-tuleles (omega_nw = gam_nw*R, R = 1/beta);
// wen_j = W^e/N az allandosult azonossagbol: 1 - omega_nw - gam_nw*pi_nw*lev_j.
// NWSPEC=2 mellett a (C) tag nem lep be, de a wen_j ertekadasa marad.
// --- v12: -DACCFORM=1 tokekoltseg-ek (mu_j), -DNWFIX=1 javitott nettovagyon
@#if ACCFORM == 1
mu_acc_E = @{ACCMUE};
mu_acc_D = @{ACCMUD};
@#endif
@#if NWFIX == 1
@#if KODJAV == 1
gam_nwx = omega_nw;          // -DKODJAV=1: a levezetes szerinti szorzo (Fable, apro lista)
@#else
gam_nwx = omega_nw*beta;
@#endif
@#endif
@#if NWSPEC >= 1
pi_nw  = @{PINW};
gam_nw = omega_nw*beta;
wen_E  = 1 - omega_nw - gam_nw*pi_nw*lev_E;
wen_D  = 1 - omega_nw - gam_nw*pi_nw*lev_D;
wen_L  = 1 - omega_nw - gam_nw*pi_nw*lev_L;
@#endif
@#if CALIB26 == 1 || CALIB26 == 2
// --- -DCALIB26 (D blokk): export- es sokkparameterek --------------------
hx = 0.50;      // review-racs (proxy 0.25-0.36 lefele torzithat); regi 0.507
mu_x = 0.545;   // Eurostat exportegyenlet-proxy 0.52-0.57; a regit megerositi
@#endif
rho_a = 0.552; rho_x = 0.625; rho_c = 0.767; rho_w = 0.661;
rho_i = 0.488; rho_pr = 0.820; rho_mx = 0.318; rho_g = 0.80;
@#if CALIB26 == 1 || CALIB26 == 2
rho_a = 0.50;   // Eurostat munkatermelekenysegi proxy, HP1600 ciklus AR(1)
@#endif
// --- -DFOREIGN: kulfoldi kereslet/kamat kalibracio (UJ, v10) ------------
// Csak akkor kerul a modellbe, ha FOREIGN==1 -- lasd terv 4.2b szakasz.
// rho_ystar/rho_rfor: ERZEKENYSEGI PONT (nem igazolt irodalmi ertek, lasd
// a fajl fejleceben es a tervben felsorolt nyitott kerdeseket).
@#if FOREIGN == 1
rho_ystar = @{RHOYSTAR};
rho_rfor  = @{RHORFOR};
eta_ystar = @{ETAYSTAR};
@#endif
// --- -DFISCAL: fiskalis blokk, 1. lepes (v11, 2026-10-25) -------------
// theta_f: a nem rezidensek altal tartott allamadossag aranya. Az alap 0,
//   amig nincs AKK/MNB-adat; a 0.4 csak szemleltetes.
// phi_b: az adossagszabaly; passziv (Leeper) feltetel: phi_b > rgbar - 1.
// bbar_g: 74% eves GDP-aranyos adossag a negyedeves GDP egysegeben (x4),
//   ellenorizendo. rgbar: egyensulyi brutto negyedeves kamat az adossagon.
// rho_m: lejarati szerkezet; 0 = egynegyedeves adossag, kb. 0.95 = kb. 5 ev.
// A sg a meglevo GDP-suly (KALIB-ban 0.203), nem uj parameter.
@#if FISCAL >= 1
theta_f = @{THETAF};
phi_b   = @{PHIB};
bbar_g  = @{BBARG};
rgbar   = @{RGBAR};
rho_m   = @{RHOM};
@#endif
// --- -DPENS: nyugdijasok (v11, 2026-10-26) -----------------------------
// om_p: a nyugdijbol finanszirozott fogyasztas sulya = nyugdijkiadas (kb. 7.5%
//   GDP) / haztartasi fogyasztas (sc). om_pt >= om_p: a nyugdijasok teljes
//   fogyasztasi sulya (robusztussag); a kulonbseg realerteken allando.
// s_tr: a nyugdijkiadas a GDP-ben -- om_p-bol szamolodik, hogy a haztartasi
//   suly es a koltsegvetes ne johessen ket kulon szambol. Itt all, mert a
//   KALIB/CALIB26 mar beallitotta a vegleges sc-t.
@#if PENS >= 1
om_p    = @{OMP};
om_pt   = @{OMPTOT};
kappa_w = @{KAPPAW};
s_tr    = om_p*sc;
@#endif
// --- v13: -DFISCK=1 kozos fiskalis blokk ------------------------------
// bbar_g: adossag a negyedeves GDP egysegeben (69% eves GDP; AKK 2025-12-31);
// fxsh: devizaarany (AKK). rgbar: brutto negyedeves atlagkamat; pibar, gambar:
// trendinflacio es -novekedes; qbar = rgbar/pg az adossagarany brutto
// kamat-novekedes szorzoja. phi_b: az adossagres felezesi ideje -DFELEZES
// negyedev. theta_h / theta_x: a forint- es a devizaadossag kulfoldi aranya
// (AKK 2026. junius; a deviza felso becsles). kap_x: a szuveren felarbol a
// kozos resz (felteves); gap_hx, gap_inf: a forint-euro hozamres es inflacios
// resze (felteves, a -200 bp felbontasa). tax_cash: a teher likviditaskorlatos
// haztartasokra juto hanyada (semleges felteves = om_no, sav 0-0.5).
@#if FISCK == 1
bbar_g = @{BBARK}; fxsh = @{FXSH};
bbar_h = (1-fxsh)*bbar_g; bbar_x = fxsh*bbar_g;
rgbar = 1.013; pibar = 1.006192; gambar = 1.004963;
pg = pibar*gambar; qbar = rgbar/pg; spbar = rgbar - 1/beta;
phi_b = qbar - 2^(-1/@{FELEZES});
rho_nh = @{RHONH}; rho_nx = @{RHONX}; rho_mh = @{RHOMH}; rho_mxg = @{RHOMX};
theta_h = @{THETAH}; theta_x = @{THETAX};
thbar = theta_h*(1-fxsh) + theta_x*fxsh;
kap_x = @{KAPX}; gap_hx = @{GAPHX}; gap_inf = @{GAPINF};
tax_ratio = @{TAXRATIO}; tax_elasticity = 1;
tax_cash = @{TAXCASH}; rev_cash = @{TAXCASH};
@#endif
// --- v13: -DNWKAM=1 a kotelezettsegek kamatozo resze (Opten, v78) -----
@#if NWKAM == 1
nwk_E = @{NWKE}; nwk_D = @{NWKD}; nwk_L = @{NWKL};
@#endif

// --- v13: -DHHB=1 hitelfelvevo haztartas -- lasd fejlec -----------------
@#if HHB >= 1
om_b = @{OMB}; om_no = @{OMNOB}; x_b = @{XB}; r_bss = @{RB};
hhp_b = @{HHPB}; nu_hh = @{NUHH}; rho_hh = @{RHOHH}; tax_b = @{TAXB}; hh_sh = @{HHSH};
@#if HHB == 2
rho_db = @{RHODB}; kap_b = @{KAPB};
@#endif
@#endif
// --- v13: -DLEVKAM=1 tokeattetel a kamatozo adossagra -- lasd fejlec -------
@#if LEVKAM == 1
lev_E = 1 + (lev_E - 1)*@{LVE}; lev_D = 1 + (lev_D - 1)*@{LVD}; lev_L = 1 + (lev_L - 1)*@{LVL};
@#endif
// --- v13: -DDRULE=1 celpalyas adossagszabaly -- lasd fejlec ---------------
@#if DRULE == 1
rho_T = @{RHOT};
@#endif
// --- v13: erzekenysegi parameterek (SIGW, NUB, EXPEL) -- lasd fejlec ------
@#if SIGW > 0
sig_w = @{SIGW};
@#endif
@#if NUB > 0
nu_b = @{NUB};
@#if EXTCLOSE >= 1
nu_uni = nu_b;
@#endif
@#endif
@#if EXPEL > 0
mu_x = @{EXPEL}*(1-hx);
@#endif
// --- v13: -DSBAR=1 a hiteles cegek tokearanya (sbar_v100) ----------------
@#if SBAR == 1
sb_E = @{SBE}; sb_D = @{SBD}; sb_L = @{SBL};
@#endif
// --- v13: -DSZOCHO=1 visszaadas szochon keresztul -- lasd fejlec ---------
@#if SZOCHO == 1
sz_debt = @{SZD};
@#if WLC > 0
wlc = @{WLC};
@#else
wlc = (sc+si+sg+sx)*(om_E*(1-zeta_E)*aa_E + om_D*(1-zeta_D)*aa_D + om_L*(1-zeta_L)*aa_L)/(om_E+om_D+om_L);
@#endif
@#endif

// --- v13: -DSWAPED=1 az E es D KKV penzugyi parametereinek csereje -- lasd fejlec ---
@#if SWAPED == 1
sw_tmp = lev_E; lev_E = lev_D; lev_D = sw_tmp;
sw_tmp = mu_acc_E; mu_acc_E = mu_acc_D; mu_acc_D = sw_tmp;
sw_tmp = lambda_acc_E; lambda_acc_E = lambda_acc_D; lambda_acc_D = sw_tmp;
@#if ACCFORM == 0
sw_tmp = omega_acc_E; omega_acc_E = omega_acc_D; omega_acc_D = sw_tmp;
@#endif
@#if SBAR == 1
sw_tmp = sb_E; sb_E = sb_D; sb_D = sw_tmp;
@#endif
@#if NWKAM == 1
sw_tmp = nwk_E; nwk_E = nwk_D; nwk_D = sw_tmp;
@#endif
@#endif

@#if CHIBGG == 1
// -DCHIBGG=1 (M1): chi_j a BGG-szerzodesbol (lasd fejlec 16.)
chi_E = @{CHIE}; chi_D = @{CHID}; chi_L = @{CHIL};
@#endif

@#if BIZBER == 1
// -DBIZBER=1 (M2): az uzleti toke resze es a rogzitett tenyezo (lasd fejlec 15.)
parameters zb_E zb_D zb_L zf_E zf_D zf_L sib_bz nbc_bz;
sib_bz = @{SIB}; nbc_bz = @{NBC};
zb_E = sib_bz*zeta_E; zb_D = sib_bz*zeta_D; zb_L = sib_bz*zeta_L;
zf_E = zeta_E - zb_E; zf_D = zeta_D - zb_D; zf_L = zeta_L - zb_L;
@#endif

model;

// === 1. Haztartasok (JV, valtozatlan) ===================================
c_o = habit/(1+habit)*c_o(-1) + 1/(1+habit)*c_o(+1)
      - (1-habit)/((1+habit)*sigma)*(r - infl(+1)) + e_c_ar;
@#if FISCK == 1
// v13: a likviditaskorlatos haztartas viseli a teher tax_cash hanyadat
c_no = w + ll - tax_cash*(@{SZK}tax_debt + tax_auto)/(om_no*sc)
       - rev_cash*rev_disc/(om_no*sc) + ftrans/(om_no*sc);
@#else
c_no = w + ll;
@#endif
@#if PENS >= 1
// -DPENS=1 (N1-N3): nyugdijas tipus a JV (76) szerint, fogyasztasi kiadasi
// sulyokkal. A nyugdijasok nem nyugdijbol fedezett resze (om_pt - om_p)
// realerteken allando (0 elteres). cl = a munkapiacon aktivak fogyasztasa.
c_p = kappa_w*w + trp;
c   = (1 - om_no - (om_pt - om_p))*c_o + (om_no - om_p)*c_no + om_p*c_p;
cl  = ((1 - om_no - (om_pt - om_p))*c_o + (om_no - om_p)*c_no)/(1 - om_pt);
@#elseif HHB >= 1
// v13 -DHHB=1: hitelfelvevo haztartas puha hitelkorlattal (terv_hhb.md)
@#if HHB == 2
// v13 -DHHB=2: torlesztesi korlat (JTM), a fogyasztas a koltsegvetesi korlatbol
d_b = rho_db*d_b(-1) + (1-rho_db)*(w + ll - rbe/(r_bss + kap_b));
r_b = r + hhp_b*(sov + bank);
@#else
c_b = habit/(1+habit)*c_b(-1) + 1/(1+habit)*c_b(+1)
      - (1-habit)/((1+habit)*sigma)*(r_b - infl(+1)) + e_c_ar;
r_b = r + hhp_b*(sov + bank) + nu_hh*(d_b - inc_b);
@#endif
rbe = rho_hh*rbe(-1) + (1-rho_hh)*r_b;
x_b*d_b = x_b*(1+r_bss)*d_b(-1) + x_b*(rbe(-1) - infl) + c_b - (1+r_bss*x_b)*inc_b;
@#if FISCK == 1 && TAXB > 0
inc_b = w + ll - tax_b*(@{SZK}tax_debt + tax_auto + rev_disc)/(om_b*sc);
@#else
inc_b = w + ll;
@#endif
@#if FISCK == 1
int_s = hh_sh*inth;
@#endif
c = (1 - om_no - om_b)*c_o + om_no*c_no + om_b*c_b;
@#else
c = (1-om_no)*c_o + om_no*c_no;
@#endif

// === 2. BGG-blokk TIPUSONKENT ===========================================
// Sajat tokehozam (rk_j) tipusonkent -- ez a v06 bizonyitott ujitasa.
ret_E = (1-eps_qw)*rk_E + eps_qw*q_E - q_E(-1);
ret_D = (1-eps_qw)*rk_D + eps_qw*q_D - q_D(-1);
ret_L = (1-eps_qw)*rk_L + eps_qw*q_L - q_L(-1);
ret_E(+1) = r - infl(+1) + efp_E + eps_q;
ret_D(+1) = r - infl(+1) + efp_D + eps_q;
ret_L(+1) = r - infl(+1) + efp_L + eps_q;
@#if ACCFORM == 1
// v12 B-forma: efpA = a BGG-felar (a hitelhez jutok koltsege); a tipus
// atlagos felara a hozzaferes aranyaban mu_acc-kal kisebb (tokekoltseg-ek).
efpA_E = chi_E*(q_E + k_E - nw_E) + @{SBKE}tsov_E*sov + tbank_E*bank@{SBKC};
efpA_D = chi_D*(q_D + k_D - nw_D) + @{SBKD}tsov_D*sov + tbank_D*bank@{SBKC};
efp_E = efpA_E - mu_acc_E*acc_E;
efp_D = efpA_D - mu_acc_D*acc_D;
@#else
efp_E = chi_E*(q_E + k_E - nw_E) + @{SBKE}tsov_E*sov + tbank_E*bank@{SBKC};
efp_D = chi_D*(q_D + k_D - nw_D) + @{SBKD}tsov_D*sov + tbank_D*bank@{SBKC};
@#endif
efp_L = chi_L*(q_L + k_L - nw_L) + @{SBKL}tsov_L*sov + tbank_L*bank@{SBKC};
@#if NWSPEC == 0
// v12 -DNWFIX=1 (alap): az adossag utan a szuveren es a banki felar is levonodik.
nw_E = omega_nw*(nw_E(-1) + lev_E*(ret_E - (r(-1) - infl)))
@#if KODJAV == 1
       + omega_nw*(r(-1) - infl)     // -DKODJAV=1: a sajat toke biztonsagos hozama
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_E - 1)*nwk_E*(tsov_E*sov(-1) + tbank_E*bank(-1))
@#else
       - gam_nwx*(lev_E - 1)*(tsov_E*sov(-1) + tbank_E*bank(-1))
@#endif
@#endif
       ;
nw_D = omega_nw*(nw_D(-1) + lev_D*(ret_D - (r(-1) - infl)))
@#if KODJAV == 1
       + omega_nw*(r(-1) - infl)     // -DKODJAV=1: a sajat toke biztonsagos hozama
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_D - 1)*nwk_D*(tsov_D*sov(-1) + tbank_D*bank(-1))
@#else
       - gam_nwx*(lev_D - 1)*(tsov_D*sov(-1) + tbank_D*bank(-1))
@#endif
@#endif
       ;
nw_L = omega_nw*(nw_L(-1) + lev_L*(ret_L - (r(-1) - infl)))
@#if KODJAV == 1
       + omega_nw*(r(-1) - infl)     // -DKODJAV=1: a sajat toke biztonsagos hozama
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_L - 1)*nwk_L*(tsov_L*sov(-1) + tbank_L*bank(-1))
@#else
       - gam_nwx*(lev_L - 1)*(tsov_L*sov(-1) + tbank_L*bank(-1))
@#endif
@#endif
       ;
@#else
// v11 / W0b: kibovitett BGG-lite alak (N = gam*V + W^e egyszerusitett azonossagbol);
// a (C) tag ad hoc (w^e_j = y_j), FELTARO -- lasd docs/terv/2026-10-04_v11_W0b_review_2a.md
// (A) omega_nw*(r(-1)-infl): a sajat toke biztonsagos hozama
// (B) gam_nw*pi_nw*lev*(ret + q(-1) + k(-1)): premium a teljes eszkozallomanyon
//     (Q_{t-1}K_t a modellben q(-1)+k(-1): a termeles is k(-1)-et hasznal)
// (C) wen_j*y_j: vallalkozoi jovedelem / belepo transzfer (csak NWSPEC=1)
nw_E = omega_nw*(nw_E(-1) + lev_E*(ret_E - (r(-1) - infl))) + omega_nw*(r(-1) - infl)
       + gam_nw*pi_nw*lev_E*(ret_E + q_E(-1) + k_E(-1))
@#if NWSPEC == 1
       + wen_E*y_E
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_E - 1)*nwk_E*(tsov_E*sov(-1) + tbank_E*bank(-1))
@#else
       - gam_nwx*(lev_E - 1)*(tsov_E*sov(-1) + tbank_E*bank(-1))
@#endif
@#endif
       ;
nw_D = omega_nw*(nw_D(-1) + lev_D*(ret_D - (r(-1) - infl))) + omega_nw*(r(-1) - infl)
       + gam_nw*pi_nw*lev_D*(ret_D + q_D(-1) + k_D(-1))
@#if NWSPEC == 1
       + wen_D*y_D
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_D - 1)*nwk_D*(tsov_D*sov(-1) + tbank_D*bank(-1))
@#else
       - gam_nwx*(lev_D - 1)*(tsov_D*sov(-1) + tbank_D*bank(-1))
@#endif
@#endif
       ;
nw_L = omega_nw*(nw_L(-1) + lev_L*(ret_L - (r(-1) - infl))) + omega_nw*(r(-1) - infl)
       + gam_nw*pi_nw*lev_L*(ret_L + q_L(-1) + k_L(-1))
@#if NWSPEC == 1
       + wen_L*y_L
@#endif
@#if NWFIX == 1
@#if NWKAM == 1
       - gam_nwx*(lev_L - 1)*nwk_L*(tsov_L*sov(-1) + tbank_L*bank(-1))
@#else
       - gam_nwx*(lev_L - 1)*(tsov_L*sov(-1) + tbank_L*bank(-1))
@#endif
@#endif
       ;
@#endif
// --- HITELHOZZAFERESI MARGO (4. lepcso) --------------------------------
// A felar csokkenese javitja a hozzaferest (korabban hitelkorlatos cegek
// bekerulnek a beruhazasi korbe). A nagyvallalatnak NINCS ilyen margoja.
@#if ACCFORM == 1
// v12 B-forma: a hozzaferes a BGG-felarra reagal (nincs onerosito hurok).
acc_E = rho_acc*acc_E(-1) - lambda_acc_E*efpA_E;
acc_D = rho_acc*acc_D(-1) - lambda_acc_D*efpA_D;
@#else
acc_E = rho_acc*acc_E(-1) - lambda_acc_E*efp_E;
acc_D = rho_acc*acc_D(-1) - lambda_acc_D*efp_D;
@#endif
// A jobb hozzaferes ADOTT q mellett is tobb beruhazast enged be -> additiv
// forcing tag a JV beruhazasi Euler-egyenletben (lasd fejlec: A FORDITAS).
i_E = 1/(1+beta)*i_E(-1) + beta/(1+beta)*i_E(+1)
      + 1/((1+beta)*psi_E)*q_E
@#if ACCFORM == 0
      + omega_acc_E*acc_E
@#endif
      + e_i_ar;
i_D = 1/(1+beta)*i_D(-1) + beta/(1+beta)*i_D(+1)
      + 1/((1+beta)*psi_D)*q_D
@#if ACCFORM == 0
      + omega_acc_D*acc_D
@#endif
      + e_i_ar;
i_L = 1/(1+beta)*i_L(-1) + beta/(1+beta)*i_L(+1)
      + 1/((1+beta)*psi_L)*q_L + e_i_ar;
k_E = (1-delta)*k_E(-1) + delta*i_E;
k_D = (1-delta)*k_D(-1) + delta*i_D;
k_L = (1-delta)*k_L(-1) + delta*i_L;
// aggregalt riportalas (nem hajt semmit)
k  = om_E*k_E + om_D*k_D + om_L*k_L;
ii = om_E*i_E + om_D*i_D + om_L*i_L;

// === 3. Termeles TIPUSONKENT (a JV harominputos szerkezetevel) ==========
// Munka+import kompozit ara, tipusonkent elteroe import-intenzitassal.
@#if SZOCHO == 1
// v13 -DSZOCHO=1: a vallalat a szochoval modositott munkakoltseget latja
szw = sz_debt*tax_debt/wlc;
wf = w + szw;
wz_E = aa_E*wf + (1-aa_E)*rer;
wz_D = aa_D*wf + (1-aa_D)*rer;
wz_L = aa_L*wf + (1-aa_L)*rer;
@#else
wz_E = aa_E*w + (1-aa_E)*rer;
wz_D = aa_D*w + (1-aa_D)*rer;
wz_L = aa_L*w + (1-aa_L)*rer;
@#endif
// Hatarkoltseg: sajat tokehozammal es sajat kompozittal.
@#if BIZBER == 1
mc_E = zb_E*rk_E + (1-zb_E)*wz_E + zf_E*z_E/rho_kz - a;
mc_D = zb_D*rk_D + (1-zb_D)*wz_D + zf_D*z_D/rho_kz - a;
mc_L = zb_L*rk_L + (1-zb_L)*wz_L + zf_L*z_L/rho_kz - a;
@#else
mc_E = zeta_E*rk_E + (1-zeta_E)*wz_E - a;
mc_D = zeta_D*rk_D + (1-zeta_D)*wz_D - a;
mc_L = zeta_L*rk_L + (1-zeta_L)*wz_L - a;
@#endif
// *** A MERET x PIAC SZETVALASZTAS LENYEGE ***
// Minden tipus MINDKET piacon ertekesit: phi_j hanyadot exportal,
// (1-phi_j)-t belfoldon. Igy a KKV is exportal es a nagyvallalat is
// ertekesit itthon -- pontosan amit a szerkezeti kritika kovetelt.
// *** A 3. LEPCSO LENYEGE: a tipus kibocsatasa a SAJAT keresletebol ***
// A d_j es x_j a sajat aron (p_j) keresztul a sajat hatarkoltsegtol fugg,
// tehat y_j MAR NEM ket kozos valtozo mechanikus kevereke.
y_E = (1-phi_E)*d_E + phi_E*x_E;
y_D = (1-phi_D)*d_D + phi_D*x_D;
y_L = (1-phi_L)*d_L + phi_L*x_L;
// Tenyezokereslet a SAJAT kibocsatasbol vezerelve.
@#if BIZBER == 1
z_E = (rho_kz*zb_E*(rk_E - wz_E) + y_E - a)/(1-zf_E);
z_D = (rho_kz*zb_D*(rk_D - wz_D) + y_D - a)/(1-zf_D);
z_L = (rho_kz*zb_L*(rk_L - wz_L) + y_L - a)/(1-zf_L);
@#else
z_E = rho_kz*zeta_E*(rk_E - wz_E) + y_E - a;
z_D = rho_kz*zeta_D*(rk_D - wz_D) + y_D - a;
z_L = rho_kz*zeta_L*(rk_L - wz_L) + y_L - a;
@#endif
@#if SZOCHO == 1
l_E = z_E - rho_z*(wf - wz_E);
l_D = z_D - rho_z*(wf - wz_D);
l_L = z_L - rho_z*(wf - wz_L);
@#else
l_E = z_E - rho_z*(w - wz_E);
l_D = z_D - rho_z*(w - wz_D);
l_L = z_L - rho_z*(w - wz_L);
@#endif
// A BGG-ben felhalmozott toke a SAJAT tipus termelesi tokekereslete.
k_E(-1) = z_E - rho_kz*(rk_E - wz_E);
k_D(-1) = z_D - rho_kz*(rk_D - wz_D);
k_L(-1) = z_L - rho_kz*(rk_L - wz_L);
// Aggregalt munka- es importkereslet.
ll = shl_E*l_E + shl_D*l_D + shl_L*l_L;
im = shm_E*(z_E - rho_z*(rer - wz_E))
   + shm_D*(z_D - rho_z*(rer - wz_D))
   + shm_L*(z_L - rho_z*(rer - wz_L));

// === 4. Jószag-szintu hatarkoltsegek (KOZOS AR!) ========================
// A ket jószag hatarkoltsege a tipusok mc_j-jenek sulyozott atlaga.
// EZ a "kozos arszint" lepcso lenyege: NINCS p_E/p_D/p_L, csak ket
// jószag-ar (infl, px), es a tipusok ezekbe aggregalodnak.
mc_d = wd_E*mc_E + wd_D*mc_D + wd_L*mc_L;
mc_x_rel = (1-s_kkv)*(wx_E*mc_E + wx_D*mc_D + wx_L*mc_L)
           + s_kkv*mc_d - px;
h_dx = xx - mu_vert*s_kkv*(mc_d - mc_x_rel);

// === 5. Phillips-gorbek (JV hibrid, valtozatlan) ========================
// --- TIPUSONKENTI Phillips-gorbek, JV hibrid (indexalt) alakban --------
// A hajtoero a SAJAT relativ hatarkoltseg (mc_j - p_j), nem a kompozit.
pi_E = beta/(1+beta*vth_p)*pi_E(+1) + vth_p/(1+beta*vth_p)*pi_E(-1)
       + lam_p/(1+beta*vth_p)*(mc_E - p_E) + eps_md;
pi_D = beta/(1+beta*vth_p)*pi_D(+1) + vth_p/(1+beta*vth_p)*pi_D(-1)
       + lam_p/(1+beta*vth_p)*(mc_D - p_D) + eps_md;
pi_L = beta/(1+beta*vth_p)*pi_L(+1) + vth_p/(1+beta*vth_p)*pi_L(-1)
@#if KODJAV == 1
       + lam_p/(1+beta*vth_p)*(mc_L - p_L) + eps_md;   // -DKODJAV=1: mint a pi_E es a pi_D
@#else
       + lam_p/(1+beta*vth_p)*(mc_L - p_L) + e_mx_ar;
@#endif
// Relativ arak mozgasa.
p_E = p_E(-1) + pi_E - infl;
p_D = p_D(-1) + pi_D - infl;
p_L = p_L(-1) + pi_L - infl;
// *** A v01-BEN DOKUMENTALT EGYSEGGYOK-CSAPDA KIKERULESE ***
// "a relativar-identitasok naiv felirasa EGYSEGGYOKOT hagy a rendszerben
//  -- a sulyozott relativar-osszeg nullara kotesevel javitottuk" (v01).
// Ez az egyenlet hatarozza meg az infl-t (hazai kompozit inflacio), tehat
// NINCS kulon infl-identitas -> nincs tulhatarozas.
0 = wd_E*p_E + wd_D*p_D + wd_L*p_L;
@#if PENS >= 1
// -DPENS=1: a szakszervezet a munkapiacon aktivak joletet sulyozza (JV) -> cl
piw  = beta/(1+beta*vth_w)*piw(+1) + vth_w/(1+beta*vth_w)*piw(-1)
       + lam_w/(1+beta*vth_w)*(@{SIGWT}/(1-habit)*(cl - habit*cl(-1))
                                + fii*ll - w) + e_w_ar;
@#else
piw  = beta/(1+beta*vth_w)*piw(+1) + vth_w/(1+beta*vth_w)*piw(-1)
       + lam_w/(1+beta*vth_w)*(@{SIGWT}/(1-habit)*(c - habit*c(-1))
                                + fii*ll - w) + e_w_ar;
@#endif
w  = w(-1) + piw - infl;

// === 6. Kereslet, kulkereskedelem (JV, valtozatlan) =====================
@#if BIZBER == 1
y_d = shd_c*c + shd_i*(sib_bz*ii + (1-sib_bz)*nbc_bz*c) + shd_g*g + shd_v*h_dx;
@#else
y_d = shd_c*c + shd_i*ii + shd_g*g + shd_v*h_dx;
@#endif
// TIPUSONKENTI hazai kereslet: CES-helyettesites a tipusok kozott.
// (A normalizacio miatt sum(wd_j*d_j) = y_d automatikusan teljesul.)
d_E = y_d - eps_ces*p_E;
d_D = y_d - eps_ces*p_D;
d_L = y_d - eps_ces*p_L;
// TIPUSONKENTI exportkereslet, JV-stilusu reszleges alkalmazkodassal.
// -DFOREIGN=1: kiegeszitve a kulfoldi kereslettel (ystar), additiv,
// eta_ystar sullyal, a (1-hx) zarojelen BELUL -- lasd terv D2/3.2-3.3.
// v12 -DEXPJV=1 (alap): JV-forma, az (1-hx) suly nelkul -- lasd fejlec.
@#if FOREIGN == 1
@#if EXPJV == 1
x_E = hx*x_E(-1) + (-mu_x*(p_E - rer) + eta_ystar*ystar) + e_x_ar;
x_D = hx*x_D(-1) + (-mu_x*(p_D - rer) + eta_ystar*ystar) + e_x_ar;
x_L = hx*x_L(-1) + (-mu_x*(p_L - rer) + eta_ystar*ystar) + e_x_ar;
@#else
x_E = hx*x_E(-1) + (1-hx)*(-mu_x*(p_E - rer) + eta_ystar*ystar) + e_x_ar;
x_D = hx*x_D(-1) + (1-hx)*(-mu_x*(p_D - rer) + eta_ystar*ystar) + e_x_ar;
x_L = hx*x_L(-1) + (1-hx)*(-mu_x*(p_L - rer) + eta_ystar*ystar) + e_x_ar;
@#endif
@#else
@#if EXPJV == 1
x_E = hx*x_E(-1) - mu_x*(p_E - rer) + e_x_ar;
x_D = hx*x_D(-1) - mu_x*(p_D - rer) + e_x_ar;
x_L = hx*x_L(-1) - mu_x*(p_L - rer) + e_x_ar;
@#else
x_E = hx*x_E(-1) + (1-hx)*(-mu_x*(p_E - rer)) + e_x_ar;
x_D = hx*x_D(-1) + (1-hx)*(-mu_x*(p_D - rer)) + e_x_ar;
x_L = hx*x_L(-1) + (1-hx)*(-mu_x*(p_L - rer)) + e_x_ar;
@#endif
@#endif
// Aggregalt export-index es -ar (bstar-hoz es riportalashoz).
xx = wx_E*x_E + wx_D*x_D + wx_L*x_L;
px = wx_E*p_E + wx_D*p_D + wx_L*p_L;
y_x = xx;
@#if BIZBER == 1
y  = sc*c + si*(sib_bz*ii + (1-sib_bz)*nbc_bz*c) + sg*g + sx*xx - sm*im;
@#else
y  = sc*c + si*ii + sg*g + sx*xx - sm*im;
@#endif
@#if FISCAL >= 1
// -DFISCAL=1, tulajdonosi zaras (O2): a kulfoldiek altal tartott theta_f
// resz utan fizetett tobblethozam a kulso poziciot terheli. Az elso tag a
// meglevo allomanyon (forintban az arfolyam is: leertekelodeskor a kulfoldi
// veszit), a masodik a valtozo adossag kulfoldi resze utani egyensulyi felar.
// A hazai resznek nincs egyenlete: a kisebb kamatbevetelt az egyosszegu ado
// pontosan ellensulyozza (ricardoi).
bstar = (1/beta)*bstar(-1) + sx*(px + xx) - sm*(rer + im)
@#if FOREIGN == 1
        - theta_f*( bbar_g*(rge(-1) - r_for(-1) - dep) + (rgbar - 1/beta)*bg(-1) );
@#else
        - theta_f*( bbar_g*(rge(-1) - dep) + (rgbar - 1/beta)*bg(-1) );
@#endif
@#elseif FISCK == 1
// v13: a kulfoldiek altal tartott allamadossag kamatjovedelme (fpay)
bstar = (1/beta)*bstar(-1) + sx*(px + xx) - sm*(rer + im) - fpay;
@#else
bstar = (1/beta)*bstar(-1) + sx*(px + xx) - sm*(rer + im);
@#endif

@#if FISCAL >= 1
// === 6b. Fiskalis blokk, 1. lepes (v11, 2026-10-25) =====================
// F1: allampapir-hozam = hazai kamat + szuveren felar
rg  = r + sov;
// F1': lejarati szerkezet -- effektiv atlagkamat az allomanyon (rho_m = 0 -> rge = rg)
rge = rho_m*rge(-1) + (1-rho_m)*rg;
@#if PENS >= 1
// N4: adossag a nyugdijkiadassal (s_tr*c_p)
bg  = rgbar*bg(-1) + bbar_g*rgbar*(rge(-1) - infl) + sg*g + s_tr*c_p - tls;
// N5: finanszirozas
@#if PENSRULE == 0
// T szabaly: a nyugdijpalya kivulrol adott, az egyosszegu ado fizeti (ricardoi)
tls = phi_b*bg(-1);
trp = e_trp;
@#else
// P szabaly: az ado nem valtozik, a nyugdij alkalmazkodik az adossaghoz
tls = 0;
trp = -(phi_b/s_tr)*bg(-1) + e_trp;
@#endif
pb     = tls - sg*g - s_tr*c_p;
@#else
// F2: adossag (a negyedeves GDP egysegeben; ado- es transzfertag ebben a lepesben 0)
bg  = rgbar*bg(-1) + bbar_g*rgbar*(rge(-1) - infl) + sg*g - tls;
// F3: adossagszabaly -- egyosszegu ado, csak az optimalizalokon (ricardoi)
tls = phi_b*bg(-1);
// riport: elsodleges egyenleg es kamatkiadas eltérése
pb     = tls - sg*g;
@#endif
intexp = bbar_g*rgbar*(rge(-1) - infl) + (rgbar-1)*bg(-1);
@#endif

@#if FISCK == 1
// === 6c. KOZOS FISKALIS BLOKK (v13) =====================================
// Minden mennyiseg a negyedeves GDP aranyaban, elteres a kiindulo palyatol.
// K1: csomagok (alapbol 0)
rev_disc = eps_revenue;
ftrans   = eps_ftrans;
// K2: uj kibocsatasu hozam. Forint: hazai kamat + a felar kozos resze, a
// belepes utan (eurm = 1) a forint-euro res nem inflacios resze nelkul.
// Deviza: a felar kozos resze, euroban a hazai kamattal egyutt.
rsh = r + kap_x*sov - eurm*(gap_hx - gap_inf);
rsx = kap_x*sov + uni*r;
// K3: tobbeves allampapir -- a hozam a varhato rovid hozamok atlaga
rgh = (1-rho_nh)*rsh + rho_nh*rgh(+1);
rgx = (1-rho_nx)*rsx + rho_nx*rgx(+1);
// K4: az allomany atlagkamata (fokozatos atarazodas)
rgeh = rho_mh*rgeh(-1)  + (1-rho_mh)*rgh;
rgex = rho_mxg*rgex(-1) + (1-rho_mxg)*rgx;
// K5: kamatkiadas-elteres a forint- es a devizaadossagon
inth = bbar_h/pg*rgeh(-1);
intx = bbar_x/pg*rgex(-1);
// K6: adossagegyenlet (a devizaresz atertekelodik, az inflacio elertekteleniti)
bg = qbar*bg(-1) + inth + intx + qbar*bbar_x*dep - qbar*bbar_g*infl
     + sg*g + ftrans - tls;
// K7: bevetelek -- automatikus (a nominalis GDP-vel) es adossagszabaly
gdp_price = sx*px - sm*rer;
tax_auto  = tax_ratio*tax_elasticity*(y + gdp_price);
@#if DRULE == 1
// v13 -DDRULE=1: hianycelos szabaly adossagkorrekcioval (vegallapot: bg = bT)
@#if DRT == 1
  @#define BTL = "(bbar_g*(y(-1) + gdp_price(-1)) + debt_target(-1))"
@#else
  @#define BTL = "debt_target(-1)"
@#endif
tax_debt  = (1-tax_pause)*( rho_T*tax_debt(-1)
            + (1-rho_T)*(inth + intx + qbar*bbar_x*dep - qbar*bbar_g*infl + sg*g + ftrans
                         + (qbar-1)*@{BTL} - tax_auto - rev_disc)
            + phi_b*(bg(-1) - @{BTL}) );
@#else
tax_debt  = phi_b*(1-tax_pause)*(bg(-1) - debt_target);
@#endif
tls       = tax_debt + tax_auto + rev_disc;
// K8: a kulfoldiek kamatjovedelme a kulso pozicioban
fpay = spbar/pg*thbar*bg(-1) + theta_x*intx
       + theta_h*(inth - bbar_h/(beta*pg)*dep);
// riport (nem hajt semmit)
pb     = tls - sg*g - ftrans;
intexp = inth + intx + bg(-1)*(rgbar-1)/pg;
bal    = pb - intexp;
dbg    = bg - bg(-1);
gvt    = qbar*bbar_x*dep - qbar*bbar_g*infl + bg(-1)*(qbar-1-(rgbar-1)/pg);
gainf  = -(theta_h*inth + theta_x*intx);
dtrf   = (1-theta_h)*inth + (1-theta_x)*intx;
fsav   = -(inth + intx);
bgy    = bg/4;
bgy_ratio = (bg - bbar_g*(y + gdp_price))/4;
@#endif

// === 7. Rezsimfuggo monetaris blokk (JV v03/v05/v06) ====================
// -DFOREIGN=1: mindket rezsimagon visszakerul a kulfoldi kamat (r_for) --
// unios agon a hazai kamatot horgonyozza, lebego agon az UIP-ban jelenik
// meg. A hazai Taylor-szabalyt (gam_i/phi_pi) NEM egeszitjuk ki r_for-ral,
// mert az EAGLE-ben sem oda kotodik -- lasd terv D-tablazat, 6. pont.
@#if EXTCLOSE == 2
// -DEXTCLOSE=2: az elozo idoszaki kulso pozicio hat (mindket rezsimben).
@#if FOREIGN == 1
(1-uni)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl - eps_r)
    + uni*(r - r_for - zsov_eu*sov + nu_uni*bstar(-1)) = 0;
(1-uni)*(r - r_for - dep(+1) + nu_b*bstar(-1) - zsov_uip*sov - e_pr_ar) + uni*dep = 0;
@#else
(1-uni)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl - eps_r)
    + uni*(r - zsov_eu*sov + nu_uni*bstar(-1)) = 0;
(1-uni)*(r - dep(+1) + nu_b*bstar(-1) - zsov_uip*sov - e_pr_ar) + uni*dep = 0;
@#endif
@#else
@#if FOREIGN == 1
(1-uni)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl - eps_r)
    + uni*(r - r_for - zsov_eu*sov + nu_uni*bstar) = 0;
(1-uni)*(r - r_for - dep(+1) + nu_b*bstar - zsov_uip*sov - e_pr_ar) + uni*dep = 0;
@#else
(1-uni)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl - eps_r)
    + uni*(r - zsov_eu*sov + nu_uni*bstar) = 0;
(1-uni)*(r - dep(+1) + nu_b*bstar - zsov_uip*sov - e_pr_ar) + uni*dep = 0;
@#endif
@#endif
rer = rer(-1) + dep - infl;

// === 8. Sokk-folyamatok =================================================
a       = rho_a*a(-1) + eps_a;
e_x_ar  = rho_x*e_x_ar(-1) + eps_x;
e_c_ar  = rho_c*e_c_ar(-1) + eps_c;
e_w_ar  = rho_w*e_w_ar(-1) + eps_w;
e_i_ar  = rho_i*e_i_ar(-1) + eps_i;
e_pr_ar = rho_pr*e_pr_ar(-1) + eps_pr;
e_mx_ar = rho_mx*e_mx_ar(-1) + eps_mx;
@#if KONSZ >= 1
// -DKONSZ=1: a konszolidacio a g szintjet tolja el; a ciklikus resz (g + kons/sg)
// a regi AR(1), igy eps_g = 0 mellett sg*g = -kons minden idoszakban pontosan.
g       = rho_g*g(-1) + eps_g - (kons - rho_g*kons(-1))/sg;
@#else
g       = rho_g*g(-1) + eps_g;
@#endif
@#if FOREIGN == 1
// Kulfoldi kereslet/kamat, tisztan hatranezo AR(1), lead nelkul -- lasd
// terv D8/7. szakasz: BK-szempontbol ket uj stabil gyokot varunk, a
// meglevo hazai gyokoket nem erinti.
ystar = rho_ystar*ystar(-1) + eps_ystar;
r_for = rho_rfor*r_for(-1) + eps_rfor;
@#endif

end;

initval;
sov = 0; bank = 0; uni = 0;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
@#if KONSZ >= 1
kons = 0;
@#endif
@#if FISCK == 1
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;

@#if SCENARIO == 1
endval;
sov = -0.005; bank = -0.001125; uni = 1;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
@#if KONSZ >= 1
kons = @{KONSZD}/100;
@#endif
@#if FISCK == 1
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#elseif SCENARIO == 2
endval;
sov = -0.00625; bank = -0.00175; uni = 1;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
@#if KONSZ >= 1
kons = @{KONSZD}/100;
@#endif
@#if FISCK == 1
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#elseif SCENARIO == 3
endval;
sov = -0.00375; bank = -0.0005; uni = 1;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
@#if KONSZ >= 1
kons = @{KONSZD}/100;
@#endif
@#if FISCK == 1
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#elseif SCENARIO == 5
// SCENARIO=5 (-DPENS=1): NINCS EURO, csak egy tartos nyugdijemeles (E2a),
// -DETRP nagysagu (alap 0.20 = az euro kozvetlen kamatmegtakaritasa / s_tr),
// 16 negyedev alatt linearisan felfutva.
endval;
sov = 0; bank = 0; uni = 0;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
e_trp = @{ETRP};
@#if FISCK == 1
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#elseif SCENARIO == 6
// SCENARIO=6 (-DKONSZ=1): NINCS EURO, csak a kiadasoldali konszolidacio
// (-DKONSZD szazalek GDP, -DKONSZN negyedev alatt felfutva).
endval;
sov = 0; bank = 0; uni = 0;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
kons = @{KONSZD}/100;
@#if FISCK == 1
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#else
// SCENARIO=4: NULLA SOKK (ellenorzo eset). Minden valtozonak vegig 0-nak
// kell lennie -- ha nem, valahol konstans szivarog be a modellbe.
endval;
sov = 0; bank = 0; uni = 0;
@#if FOREIGN == 1
ystar = 0; r_for = 0;
@#endif
@#if PENS >= 1
e_trp = 0;
@#endif
@#if KONSZ >= 1
kons = 0;
@#endif
@#if FISCK == 1
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
@#endif
end;
@#endif

steady;

@#if SCENARIO == 1
shocks;
var uni;  periods 1:12; values 0;
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values -0.00025 -0.0005 -0.00075 -0.001 -0.00125 -0.0015 -0.00175 -0.002
       -0.00225 -0.0025 -0.00275 -0.003 -0.0035 -0.004 -0.0045 -0.005;
var bank;
periods 1:12 13 14 15 16;
values 0 -0.00028125 -0.0005625 -0.00084375 -0.001125;
end;
@#elseif SCENARIO == 2
shocks;
var uni;  periods 1:12; values 0;
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values -0.0003125 -0.000625 -0.0009375 -0.00125 -0.0015625 -0.001875
       -0.0021875 -0.0025 -0.0028125 -0.003125 -0.0034375 -0.00375
       -0.004375 -0.005 -0.005625 -0.00625;
var bank;
periods 1:12 13 14 15 16;
values 0 -0.0004375 -0.000875 -0.0013125 -0.00175;
end;
@#elseif SCENARIO == 3
shocks;
var uni;  periods 1:12; values 0;
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values -0.0001875 -0.000375 -0.0005625 -0.00075 -0.0009375 -0.001125
       -0.0013125 -0.0015 -0.0016875 -0.001875 -0.0020625 -0.00225
       -0.002625 -0.003 -0.003375 -0.00375;
var bank;
periods 1:12 13 14 15 16;
values 0 -0.000125 -0.00025 -0.000375 -0.0005;
end;
@#elseif SCENARIO == 5
shocks;
var e_trp;
periods
@#for k in 1:15
  @{k}
@#endfor
;
values
@#for k in 1:15
  (@{ETRP}*@{k}/16)
@#endfor
;
end;
@#else
shocks;
var uni; periods 1:12; values 0;
end;
@#endif
@#if KONSZ >= 1 && KONSZN > 1 && SCENARIO != 4
// -DKONSZ=1: a konszolidacio linearis felfutasa (1..KONSZN-1); a KONSZN.
// negyedevtol a teljes -DKONSZD (endval). A sov/bank/uni blokkjaihoz hozzaadodik.
shocks;
var kons;
periods
@#for k in 1:(KONSZN-1)
  @{k}
@#endfor
;
values
@#for k in 1:(KONSZN-1)
  (@{KONSZD}/100*@{k}/@{KONSZN})
@#endfor
;
end;
@#endif
@#if FISCK == 1 && SCENARIO <= 3
// v13: az eurotagsag jelzoje (eurm) az uni-val egyutt valt (belepes a 13. negyedevben)
shocks;
var eurm; periods 1:12; values 0;
end;
@#endif
@#if FISCK == 1 && FISCPAUSE > 0
// v13: -DFISCPAUSE -- az adossagszabaly szunetel az elso FISCPAUSE negyedevben
shocks;
var tax_pause; periods 1:@{FISCPAUSE}; values 1;
end;
@#endif

perfect_foresight_setup(periods=@{HORIZON});
perfect_foresight_solver;
