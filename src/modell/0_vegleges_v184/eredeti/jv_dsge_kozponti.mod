/*
 * jv_dsge_kozponti.mod -- a helyi modell KOZPONTI ESETE, makrok nelkul (a tanarnak)
 * ===================================================================================
 * Az euro hatasa a magyar vallalattipusokra: E = exportalo KKV, D = belpiaci KKV, L = nagyvallalat.
 * Alap: Jakab Z. - Vilagi B. (2008), MNB WP 2008/9 (JV), harom vallalattipusra bontva, tipusonkenti BGG-fele penzugyi
 * gyorsitoval es KKV-hitelhozzaferessel, kozos fiskalis blokkal es rezsimfuggo monetaris blokkal (forint / euro).
 * A teljes leiras: codex/leiras_v162/modell_leiras.tex (PDF); az egyenletszamok es a jelolesek ott vannak.
 *
 * Ez a fajl a codex/rogzites_v184/jv_dsge_helyi.mod kibontott valtozata a helyi kozponti beallitassal
 * (-DTRADE=2 -DZDEC=1 -DRHOZ=0.9 -DZUIP=0.278 -DZEU=0.278, a tobbi kapcsolo alaperteken). Nincs benne makro-elagazas es
 * makro-hivatkozas: minden egyenlet es parameter a tenyleges ertekevel all. A kapcsolos valtozatok (4. fejezet a leirasban)
 * a forrasfajlban erhetok el.
 *
 * Linearis modell, negyedeves gyakorisag; minden valtozo szazalekos (log) elteres a kiindulo, euro nelkuli allandosult
 * allapottol. 112 egyenlet (a Dynare segedvaltozokat ad hozza az exogen palyak kesleltetesehez):
 *   94 erdemi, 8 sokkfolyamat, 10 fiskalis riportvaltozo. Az n_xD, xD_t, v_F, n_F (a kereskedelmi csatorna
 *   keresleteltolasos alakjanak allapotai) ebben a beallitasban azonosan nullak.
 *
 * A cegek felara az euroval osszesen 100 bp-tal csokken: 35 bp a szuveren felar athatasa (tsov_j = 0,175) es 65 bp a
 * devizapremium (tdpr = 0,325, a szuveren felar palyajaval aranyosan). A banki felar nem csokken (a hat euro-belepo adata
 * szerint; a forrasfajlban kapcsoloval visszakapcsolhato), ezert ebben a fajlban nincs banki felartag.
 * A nevleges arfolyam a Tanacs dontesetol (11. negyedev) rogzitett (ufx); addig es utana a forint-, illetve az euro-ag ervenyes.
 * Ezt a kilenc euro-belepo (2007-2026) adata tamasztja ala: a dontes utan a piaci arfolyam mar az atvaltasi arfolyamon allt.
 *
 * Dontes alatt (a tanarnak jelezve): a kereskedelmi csatorna alakja (itt: koltsegek, TRADE=2), a kulso zaras
 * (a szuveren felar euro-agi resze itt a belepes utan lecseng, zd; az adossagrugalmas felar nu_uni) es az, hogy a
 * devizapremium a haztartasok kamatan is hasson-e (itt csak a cegek felaraban hat).
 *
 * Futtatas: dynare jv_dsge_kozponti   (Dynare 6-7; a megoldo a varakozasi hibakat kezelo tokeletes elorelatas)
 */
var
    // 1. haztartasok, aggregatumok
    c_o c_no c ii k
    // 2-3. tipusonkent: toke, beruhazas, tokeertek, hozam, felar, nettovagyon, berleti dij, kompozit ar, hatarkoltseg, tenyezok, kibocsatas
    k_E i_E q_E ret_E efp_E nw_E rk_E wz_E mc_E z_E l_E y_E
    k_D i_D q_D ret_D efp_D nw_D rk_D wz_D mc_D z_D l_D y_D
    k_L i_L q_L ret_L efp_L nw_L rk_L wz_L mc_L z_L l_L y_L
    // KKV hitelhozzaferes (B-forma): BGG-felar es a hitelhez juto cegek tokesulya
    efpA_E efpA_D acc_E acc_D
    ll im
    // 4. arak, berek
    w piw infl px
    p_E p_D p_L pi_E pi_D pi_L
    pxf_E pxf_D pxf_L pixf_E pixf_D pixf_L
    // 5. kereslet, kulkereskedelem, kulso merleg
    y_d d_E d_D d_L mf x_E x_D x_L xx y bstar
    n_xD xD_t v_F n_F
    // 6. fiskalis blokk (pb ... bgy_ratio: riport)
    rs rgn rgef intg
    bg tax_auto tax_debt tls fpay ftrans rev_disc gdp_price
    pb intexp bal dbg gvt gainf dtrf fsav bgy bgy_ratio
    // 7. monetaris rezsim, arfolyam
    r dep rer
    zd
    // 8. sokkok
    a g e_c_ar e_x_ar e_w_ar e_i_ar e_pr_ar e_mx_ar
;
varexo
    sov uni ufx
    ucr
    eps_a eps_x eps_c eps_md eps_mx eps_w eps_i eps_q eps_r eps_pr eps_g
    eurm tax_pause eps_revenue eps_ftrans debt_target
;
parameters
    // JV-mag
    beta delta sigma habit om_no theta_w fii
    xi_p vth_p xi_x vth_x xi_w vth_w lam_p lam_x lam_w
    rho_kz rho_z hx mu_x gam_i phi_pi efp_ss eps_qw omega_nw gam_nwx
    rho_a rho_x rho_c rho_w rho_i rho_pr rho_mx rho_g
    // tipusok
    om_E om_D om_L phi_E phi_D phi_L shl_E shl_D shl_L
    zeta_E zeta_D zeta_L aa_E aa_D aa_L chi_E chi_D chi_L psi_E psi_D psi_L lev_E lev_D lev_L
    mu_acc_E mu_acc_D rho_acc lambda_acc_E lambda_acc_D
    sb_E sb_D sb_L tsov_E tsov_D tsov_L tdpr eps_ces
    // makrosulyok es szarmaztatott sulyok
    sc si sg sx sm shd_c shd_i shd_g
    wd_E wd_D wd_L wx_E wx_D wx_L shm_E shm_D shm_L kw_E kw_D kw_L
    kz_ss ka_ss impq_ss sf_E sf_D sf_L mw_E mw_D mw_L eta_m fsh
    mu_x_E mu_x_D mu_x_L
    trd trd_E trd_D trd_L entry_d dx_x timp tmf entry_f ew_E ew_D ew_L
    texp tfin
    // kulso zaras, euro
    nu_b nu_uni zsov_eu zsov_uip rho_zd
    // fiskalis blokk
    bbar_g bbar_h bbar_x fxsh rgbar pibar gambar pg qbar spbar phi_b rho_T
    rho_n rho_m theta_h theta_f theta_dep thbar
    kap_x gap_hx gap_inf tax_ratio tax_elasticity tax_cash rev_cash
        // riport (nem hajt semmit)
    nu_nf nwb_E nwb_D nwb_L
;
// =====================================================================================================
// PARAMETEREK. Negyedeves gyakorisag; a valtozok szazalekos (log) elteresek a kiindulo palyatol.
// =====================================================================================================
// --- 1. JV-mag: Jakab-Vilagi (2008, MNB WP 2008/9) becsult ertekei, valtozatlanul ---------------------------------------
beta = 0.99; delta = 0.025;
sigma = 1.814; habit = 0.646; om_no = 0.25;          // om_no: a likviditaskorlatos haztartasok aranya
theta_w = 3.0; fii = 2.0;                            // ber-helyettesitesi rugalmassag, a munkakinalat inverz rugalmassaga
xi_p = 0.921; vth_p = 0.431;                         // hazai ar: Calvo, indexalas
xi_x = 0.810; vth_x = 0.494;                         // exportar (devizaban): Calvo, indexalas
xi_w = 0.657; vth_w = 0.185;                         // ber: Calvo, indexalas
lam_p = (1-xi_p)*(1-beta*xi_p)/xi_p;
lam_x = (1-xi_x)*(1-beta*xi_x)/xi_x;
lam_w = (1-xi_w)*(1-beta*xi_w)/(xi_w*(1+theta_w*fii));
rho_kz = 0.80; rho_z = 0.50;                         // helyettesites: toke vs kompozit, munka vs import
mu_x = 0.534; hx = 0.507;                            // exportkereslet: azonnali rugalmassag, perzisztencia (hosszu tavon 1,08)
gam_i = 0.761; phi_pi = 1.379;                       // Taylor-szabaly (forint-ag)
// A tokehozam BGG-definiciojabol (Bernanke-Gertler-Gilchrist 1999): R^k_t = [r^k_t + (1-delta)*Q_t] / Q_{t-1}.
// Q = 1 korul linearizalva: ret = (r^k_ss/R^k_ss)*rk + ((1-delta)/R^k_ss)*q - q(-1), tehat eps_qw = (1-delta)/R^k_ss,
// ahol az allandosult tokehozam R^k_ss = 1/beta + efp_ss (a biztonsagos realkamat plusz a kulso finanszirozasi felar).
// efp_ss: BGG (1999) allandosult felara, evi 200 bp = negyedevente 0,005.
efp_ss = 0.005;
eps_qw = (1-delta)/(1/beta + efp_ss);               // = 0,9605
omega_nw = 0.95; gam_nwx = omega_nw;           // nettovagyon-perzisztencia (BGG-tuleles * R)
rho_a = 0.552; rho_x = 0.625; rho_c = 0.767; rho_w = 0.661;
rho_i = 0.488; rho_pr = 0.820; rho_mx = 0.318; rho_g = 0.80;
// --- 2. Vallalattipusok: Opten-panel 2017-2025, legalabb 10 fo, E = legalabb 50% export (csapatkalibracio, 2026-10-07) -------
om_E = 0.0825; om_D = 0.3815; om_L = 0.5361;         // kibocsatasi sulyok
phi_E = 0.803; phi_D = 0.0475; phi_L = 0.4849;       // exportarany
shl_E = 0.0607/(0.0607+0.561+0.4495);                // foglalkoztatasi sulyok, osszeguk 1-re normalva (a forras 1,0712-t ad)
shl_D = 0.561/(0.0607+0.561+0.4495);
shl_L = 0.4495/(0.0607+0.561+0.4495);
zeta_E = 0.071; zeta_D = 0.116; zeta_L = 0.087;      // tokehanyad (lent a GDP-azonossaghoz skalazva)
aa_E = 0.1183; aa_D = 0.1447; aa_L = 0.1388;         // munka a munka-import kompozitban (lent skalazva)
chi_E = 0.04; chi_D = 0.04; chi_L = 0.04;            // BGG: a felar tokeattetel-rugalmassaga
psi_E = 8.0; psi_D = 8.43; psi_L = 13.0;             // beruhazasi igazitasi koltseg
lev_E = 1 + (1.8531 - 1)*0.3691;                     // tokeattetel a kamatozo adossagra (LEVKAM): 1 + (eszkoz/sajat toke - 1)
lev_D = 1 + (1.7389 - 1)*0.3937;                     //   * a kotelezettsegek kamatozo resze (Opten, v94/v103)
lev_L = 1 + (2.2486 - 1)*0.3297;
sb_E = 0.6; sb_D = 0.4; sb_L = 0.47;         // a hiteles cegek tokearanya (Opten, v100)
tsov_E = 0.175; tsov_D = 0.175; tsov_L = 0.175;      // kozponti: tipusonkent azonos (horvat belepes, MNB; v123)
tdpr = 0.325;                                     // devizapremium a cegek felaraban: 65 bp a sov -200 bp-os palyajaval aranyosan (v173-v177)
eps_ces = 6;
// KKV hitelhozzaferes (B-forma, Asztalos A. osszeteteles levezetese; GitHub v12 ACCFORM=1): a tipus tokejenek acc_j resze hitelhez
// juto cegeknel van; a hitelkorlatos cegek belso forrasa mu_j-vel dragabb (a korlatossag ara, negyedeves).
mu_acc_E = 0.0051; mu_acc_D = 0.0116;       // merve: Opten, t163k (a hitelkorlatos es a hitelhez juto KKV-k forraskoltseg-kulonbsege)
rho_acc = 0.85;                               // perzisztencia: modellalapertek, horgonyzatlan (a 0,9673 Opten-ertek csak leiro, erzekenyseg)
lambda_acc_E = 2.0; lambda_acc_D = 2.5;           // a hozzaferes erzekenysege a BGG-felarra (v07), horgonyzatlan
// --- 3. GDP-felhasznalasi sulyok (KSH, 2015-2024) es szarmaztatott sulyok -----------------------------------------------
sc = 0.497; si = 0.267; sg = 0.203; sx = 0.829; sm = 0.796;
shd_c = sc/(sc+si+sg); shd_i = si/(sc+si+sg); shd_g = sg/(sc+si+sg);
sf_E = 0.4632; sf_D = 0.2806; sf_L = 0.3841;      // import a tipus hazai piacan (OECD ICIO 2017-2022, Opten-sulyokkal; t148)
eta_m = 1; fsh = 0.2817;                       // Armington-rugalmassag; a vegso termek resze a teljes importban (ICIO)
wd_E = om_E*(1-phi_E)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));   // hazai ertekesitesi sulyok
wd_D = om_D*(1-phi_D)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wd_L = om_L*(1-phi_L)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wx_E = om_E*phi_E/(om_E*phi_E+om_D*phi_D+om_L*phi_L);                   // exportsulyok
wx_D = om_D*phi_D/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
wx_L = om_L*phi_L/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
// Konzisztens allandosult allapot (SSKONZ): a tokehanyad atlaga ZETABAR, a koztes import aranya a GDP-azonossage
kz_ss  = 0.233*(om_E+om_D+om_L)/(om_E*zeta_E + om_D*zeta_D + om_L*zeta_L);
zeta_E = kz_ss*zeta_E; zeta_D = kz_ss*zeta_D; zeta_L = kz_ss*zeta_L;
impq_ss = sm*(1-fsh)/(sc+si+sg+sx-sm*fsh);
ka_ss  = (om_E*(1-zeta_E) + om_D*(1-zeta_D) + om_L*(1-zeta_L) - impq_ss*(om_E+om_D+om_L))
         /(om_E*(1-zeta_E)*aa_E + om_D*(1-zeta_D)*aa_D + om_L*(1-zeta_L)*aa_L);
aa_E = ka_ss*aa_E; aa_D = ka_ss*aa_D; aa_L = ka_ss*aa_L;
shm_E = om_E*(1-aa_E)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));       // koztesimport-sulyok
shm_D = om_D*(1-aa_D)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
shm_L = om_L*(1-aa_L)/(om_E*(1-aa_E)+om_D*(1-aa_D)+om_L*(1-aa_L));
kw_E = om_E*zeta_E/(om_E*zeta_E+om_D*zeta_D+om_L*zeta_L);               // tokesulyok (k es ii aggregalasa)
kw_D = om_D*zeta_D/(om_E*zeta_E+om_D*zeta_D+om_L*zeta_L);
kw_L = om_L*zeta_L/(om_E*zeta_E+om_D*zeta_D+om_L*zeta_L);
mw_E = wd_E*sf_E/(1-sf_E)/(wd_E*sf_E/(1-sf_E)+wd_D*sf_D/(1-sf_D)+wd_L*sf_L/(1-sf_L));   // vegsoimport-sulyok
mw_D = wd_D*sf_D/(1-sf_D)/(wd_E*sf_E/(1-sf_E)+wd_D*sf_D/(1-sf_D)+wd_L*sf_L/(1-sf_L));
mw_L = wd_L*sf_L/(1-sf_L)/(wd_E*sf_E/(1-sf_E)+wd_D*sf_D/(1-sf_D)+wd_L*sf_L/(1-sf_L));
mu_x_L = mu_x/(2*(wx_E + wx_D) + wx_L);      // tipusonkenti exportrugalmassag: KKV = 2 * nagyvallalat (Berthou-Dhyne 2018),
mu_x_E = 2*mu_x_L;                            //   az aggregatum (wx-sulyos atlag) a JV-ertek
mu_x_D = 2*mu_x_L;
// --- 4. Az euro kereskedelmi csatornaja, koltsegek alak (tau = 3%: Polak 2019; theta = 5: Head-Mayer 2014; euroovezeti reszek: Eurostat 2025)
// A keresleteltolasos alak parameterei (trd, entry_d, tmf, entry_f) itt nullak.
trd = 0.586*0*(1-0.25);                    // keresleteltolas a meglevo exportoroknel
trd_E = trd*mu_x_E/mu_x; trd_D = trd*mu_x_D/mu_x; trd_L = trd*mu_x_L/mu_x;
entry_d = 0.586*0*0.25/wx_D;               // uj KKV-exportorok (a tau SENT resze)
dx_x = 0.025;
timp = 0.533*0.006;                              // tau/theta = 0,006 szorozva az euroovezeti resszel: koztes import, export, vegso import
texp = 0.586*0.006;
tfin = 0.6*0.006;
tmf = 0.6*0*(1-0.25);                   // a kulfoldi termelok szimmetrikus elonye a hazai piacon
entry_f = 0.6*0*0.25;
ew_E = 1/(mw_E + mw_D); ew_D = ew_E; ew_L = 0;
// --- 5. Kulso zaras es az euro felarcsatornai --------------------------------------------------------------------------
nu_b = 0.002; nu_uni = 0.001;                  // adossagrugalmas felar: forint / euro (sajat EU-panelbecsles, v116)
zsov_uip = 0.278;                                 // a szuveren felar resze az UIP-ban (belepes elotti felertekelodes; SK-CZ 1,4 pp-ra kalibralva)
zsov_eu = 0.278;                                  // ugyanez az euro-agi kamatban; a belepes utan rho_zd-vel lecseng
rho_zd = 0.9;                                     // a lecsenges uteme (sav 0,8-0,9)
// --- 6. Fiskalis blokk (AKK 2025-2026; RF0 parameterei a reszletes blokk kamatpalyajahoz illesztve, v138) -------------------
bbar_g = 2.7737; fxsh = 0.294;                  // adossag a negyedeves GDP egysegeben (69% eves GDP); devizaarany
bbar_h = (1-fxsh)*bbar_g; bbar_x = fxsh*bbar_g;
rgbar = 1.013; pibar = 1.006192; gambar = 1.004963; // brutto atlagkamat, trendinflacio, trendnovekedes (negyedeves)
pg = pibar*gambar; qbar = rgbar/pg; spbar = rgbar - 1/beta;
phi_b = qbar - 2^(-1/20);                   // adossagkorrekcio: a res felezesi ideje 20 negyedev
rho_T = 0.5;
rho_n = 0.958462; rho_m = 0.93957; theta_h = 0.2227; theta_f = 0.3447;
thbar = theta_h*(1-fxsh) + 0.968*fxsh;          // a kulfoldiek altal tartott resz (forint / deviza)
theta_dep = theta_h*bbar_h/(beta*pg);
kap_x = 0.38; gap_hx = 0.0031; gap_inf = 0.00125;   // a -200 bp felbontasa (v88): kozos resz; forint-euro res; inflacios resze
tax_ratio = 0.344; tax_elasticity = 1;
tax_cash = 0.25; rev_cash = 0.25;       // a teher likviditaskorlatos haztartasra juto hanyada (sav 0-0,5)
// --- Riport: a feltevesek ellenorzese (nem hajtanak semmit) ------------------------------------------------------------
// nu_nf: a vegso kereslet nem vallalati, importmentes resze, amellyel a piac urul (ICIO: 0,26-0,33); v154c
nu_nf = (sc+si+sg - sm*fsh - sm*fsh/(wd_E*sf_E/(1-sf_E)+wd_D*sf_D/(1-sf_D)+wd_L*sf_L/(1-sf_L)))/(sc+si+sg);
// nwb_j: a hiteles cegek nettovagyon-aranya a tipusban (0 es 1 kozott kell legyen); v154d
nwb_E = lev_E*sb_E - (lev_E - 1); nwb_D = lev_D*sb_D - (lev_D - 1); nwb_L = lev_L*sb_L - (lev_L - 1);
model;
// =====================================================================================================
// 1. HAZTARTASOK (JV)
// Optimalizalo haztartas: szokasperzisztens Euler-egyenlet (h = habit, sigma). A likviditaskorlatos haztartas
// (om_no reszarany) a munkajovedelmet fogyasztja, es viseli az adok tax_cash hanyadat; a fiskalis tetelek a negyedeves GDP
// aranyaban vannak, ezert osztunk om_no*sc-vel (a likviditaskorlatos fogyasztas sulya a GDP-ben).
// =====================================================================================================
c_o = habit/(1+habit)*c_o(-1) + 1/(1+habit)*c_o(+1)
      - (1-habit)/((1+habit)*sigma)*(r - infl(+1)) + e_c_ar;
c_no = w + ll - tax_cash*(tax_debt + tax_auto)/(om_no*sc)
       - rev_cash*rev_disc/(om_no*sc) + ftrans/(om_no*sc);
c = (1-om_no)*c_o + om_no*c_no;
// =====================================================================================================
// 2. TOKE ES PENZUGYI GYORSITO TIPUSONKENT (BGG, JV-alak; E = exportalo KKV, D = belpiaci KKV, L = nagyvallalat)
// ret_j: a toke hozama (berleti dij es tokeerteknyereseg); arbitrazs: E ret_j(+1) = r - E infl(+1) + efp_j.
// efp_j: kulso finanszirozasi felar = BGG-tag (chi_j * tokeattetel) + a felar atgyuruzese a hiteles cegekre.
//   A felar s = (tsov_j + tdpr)*sov (sov: a szuveren felar exogen palyaja; tsov_j: athatas, tdpr: devizapremium), sulya sb_j: a hiteles cegek
//   tokearanya (Opten, v100). A hitel nelkuli cegek tokekoltseget a felar nem erinti.
// nw_j: nettovagyon. A BGG-szerzodesbol: nw = omega_nw*[nw(-1) + lev*(ret - r(-1) + infl)] + omega_nw*(r(-1) - infl)
//   - (lev - 1)*s(-1). Az utolso tag a hiteles cegek adossaganak kamatterhe (lev_j - 1 = a tipus kamatozo adossaga / sajat toke,
//   LEVKAM). A ket hely kovetkezetes: a felar egyuttes hatasa a nettovagyonra -(lev_j*sb_j - (lev_j - 1))*s = -(N_b/N)*s,
//   a hiteles cegek nettovagyon-aranya (riport: nwb_j). Idozites: a hitelt t-ben veszik fel, a kamatot t+1-ben fizetik.
// =====================================================================================================
ret_E = (1-eps_qw)*rk_E + eps_qw*q_E - q_E(-1);
ret_D = (1-eps_qw)*rk_D + eps_qw*q_D - q_D(-1);
ret_L = (1-eps_qw)*rk_L + eps_qw*q_L - q_L(-1);
ret_E(+1) = r - infl(+1) + efp_E + eps_q;
ret_D(+1) = r - infl(+1) + efp_D + eps_q;
ret_L(+1) = r - infl(+1) + efp_L + eps_q;
// KKV: a BGG-felar (efpA) a hitelhez juto cegeke; a tipus atlagos felara a hitelhez jutok tokesulyaval (acc) mu-vel csokken,
// a tokesuly a BGG-felarra reagal (nincs onerosito hurok). A nagyvallalatnak nincs hozzaferesi margoja.
efpA_E = chi_E*(q_E + k_E - nw_E) + sb_E*(tsov_E + tdpr)*sov;
efpA_D = chi_D*(q_D + k_D - nw_D) + sb_D*(tsov_D + tdpr)*sov;
efp_E = efpA_E - mu_acc_E*acc_E;
efp_D = efpA_D - mu_acc_D*acc_D;
acc_E = rho_acc*acc_E(-1) - lambda_acc_E*efpA_E;
acc_D = rho_acc*acc_D(-1) - lambda_acc_D*efpA_D;
efp_L = chi_L*(q_L + k_L - nw_L) + sb_L*(tsov_L + tdpr)*sov;
nw_E = omega_nw*(nw_E(-1) + lev_E*(ret_E - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_E - 1)*(tsov_E + tdpr)*sov(-1)
       ;
nw_D = omega_nw*(nw_D(-1) + lev_D*(ret_D - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_D - 1)*(tsov_D + tdpr)*sov(-1)
       ;
nw_L = omega_nw*(nw_L(-1) + lev_L*(ret_L - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_L - 1)*(tsov_L + tdpr)*sov(-1)
       ;
// Beruhazas: JV tokeigazitasi koltseges Euler-egyenlet (psi_j), a tokeallomany egyenlete, aggregalas tokesulyokkal.
i_E = 1/(1+beta)*i_E(-1) + beta/(1+beta)*i_E(+1)
      + 1/((1+beta)*psi_E)*q_E
      + e_i_ar;
i_D = 1/(1+beta)*i_D(-1) + beta/(1+beta)*i_D(+1)
      + 1/((1+beta)*psi_D)*q_D
      + e_i_ar;
i_L = 1/(1+beta)*i_L(-1) + beta/(1+beta)*i_L(+1)
      + 1/((1+beta)*psi_L)*q_L + e_i_ar;
k_E = (1-delta)*k_E(-1) + delta*i_E;
k_D = (1-delta)*k_D(-1) + delta*i_D;
k_L = (1-delta)*k_L(-1) + delta*i_L;
k  = kw_E*k_E + kw_D*k_D + kw_L*k_L;
ii = kw_E*i_E + kw_D*i_D + kw_L*i_L;
// =====================================================================================================
// 3. TERMELES TIPUSONKENT (JV harominputos szerkezet: toke + munka-import kompozit)
// wz_j: a munka-import kompozit ara (aa_j munkahanyad); mc_j: hatarkoltseg; y_j: a tipus kibocsatasa a sajat hazai (d_j) es
// export (x_j) keresletebol, phi_j exportarannyal; z_j, l_j, k_j: tenyezokereslet; im: koztes import.
// =====================================================================================================
wz_E = aa_E*w + (1-aa_E)*(rer - timp*ucr);
wz_D = aa_D*w + (1-aa_D)*(rer - timp*ucr);
wz_L = aa_L*w + (1-aa_L)*(rer - timp*ucr);
mc_E = zeta_E*rk_E + (1-zeta_E)*wz_E - a;
mc_D = zeta_D*rk_D + (1-zeta_D)*wz_D - a;
mc_L = zeta_L*rk_L + (1-zeta_L)*wz_L - a;
y_E = (1-phi_E)*d_E + phi_E*(x_E - texp*ucr);
y_D = (1-phi_D)*d_D + phi_D*(xD_t - texp*ucr);
y_L = (1-phi_L)*d_L + phi_L*(x_L - texp*ucr);
z_E = rho_kz*zeta_E*(rk_E - wz_E) + y_E - a;
z_D = rho_kz*zeta_D*(rk_D - wz_D) + y_D - a;
z_L = rho_kz*zeta_L*(rk_L - wz_L) + y_L - a;
l_E = z_E - rho_z*(w - wz_E);
l_D = z_D - rho_z*(w - wz_D);
l_L = z_L - rho_z*(w - wz_L);
k_E(-1) = z_E - rho_kz*(rk_E - wz_E);
k_D(-1) = z_D - rho_kz*(rk_D - wz_D);
k_L(-1) = z_L - rho_kz*(rk_L - wz_L);
ll = shl_E*l_E + shl_D*l_D + shl_L*l_L;
im = shm_E*(z_E - rho_z*((rer - timp*ucr) - wz_E))
   + shm_D*(z_D - rho_z*((rer - timp*ucr) - wz_D))
   + shm_L*(z_L - rho_z*((rer - timp*ucr) - wz_L));
// =====================================================================================================
// 4. ARAK ES BEREK (JV hibrid Phillips-gorbek)
// pi_j: a tipus hazai arainak inflacioja, a sajat relativ hatarkoltseg hajtja; p_j: relativ ar a hazai kompozithoz.
// A hazai kompozit inflaciot (infl) a sulyozott relativ arak nullara kotese hatarozza meg (nincs kulon infl-egyenlet).
// pixf_j / pxf_j: devizaban ragados exportar (LCP, JV export-Calvo); piw / w: berinflacio es realber (JV).
// =====================================================================================================
pi_E = beta/(1+beta*vth_p)*pi_E(+1) + vth_p/(1+beta*vth_p)*pi_E(-1)
       + lam_p/(1+beta*vth_p)*(mc_E - p_E) + eps_md;
pi_D = beta/(1+beta*vth_p)*pi_D(+1) + vth_p/(1+beta*vth_p)*pi_D(-1)
       + lam_p/(1+beta*vth_p)*(mc_D - p_D) + eps_md;
pi_L = beta/(1+beta*vth_p)*pi_L(+1) + vth_p/(1+beta*vth_p)*pi_L(-1)
       + lam_p/(1+beta*vth_p)*(mc_L - p_L) + eps_md;
p_E = p_E(-1) + pi_E - infl;
p_D = p_D(-1) + pi_D - infl;
p_L = p_L(-1) + pi_L - infl;
0 = wd_E*p_E + wd_D*p_D + wd_L*p_L;
pixf_E = beta/(1+beta*vth_x)*pixf_E(+1) + vth_x/(1+beta*vth_x)*pixf_E(-1)
       + lam_x/(1+beta*vth_x)*(mc_E - rer - texp*ucr - pxf_E);
pxf_E = pxf_E(-1) + pixf_E;
pixf_D = beta/(1+beta*vth_x)*pixf_D(+1) + vth_x/(1+beta*vth_x)*pixf_D(-1)
       + lam_x/(1+beta*vth_x)*(mc_D - rer - texp*ucr - pxf_D);
pxf_D = pxf_D(-1) + pixf_D;
pixf_L = beta/(1+beta*vth_x)*pixf_L(+1) + vth_x/(1+beta*vth_x)*pixf_L(-1)
       + lam_x/(1+beta*vth_x)*(mc_L - rer - texp*ucr - pxf_L);
pxf_L = pxf_L(-1) + pixf_L;
piw  = beta/(1+beta*vth_w)*piw(+1) + vth_w/(1+beta*vth_w)*piw(-1)
       + lam_w/(1+beta*vth_w)*(sigma/(1-habit)*(c - habit*c(-1))
                                + fii*ll - w) + e_w_ar;
w  = w(-1) + piw - infl;
// =====================================================================================================
// 5. KERESLET, KULKERESKEDELEM, KULSO MERLEG
// y_d: hazai vegso kereslet; d_j: a tipus hazai kereslete (CES a tipusok kozott, eps_ces; Armington-importverseny sf_j importaranyal,
// eta_m rugalmassaggal); mf: vegso import. A vegso kereslet nu_nf (0,304) hanyada nem vallalati termek (allam, oktatas,
// egeszsegugy, lakas), importmentes es aranyosan mozog: ezzel a tipusok hazai ertekesitese pontosan megegyezik a kiadasi oldal
// vallalati reszevel (v154c). x_j: exportkereslet (JV reszleges alkalmazkodas, hx; tipusonkenti rugalmassag mu_x_j).
// Az euro kereskedelmi csatornaja itt a kereskedes koltseget csokkenti (texp, timp, tfin, a hitelesseggel sulyozott ucr-rel).
// n_xD, xD_t, v_F, n_F: a keresleteltolasos alak allapotai, itt azonosan nullak. y: GDP a kiadasi oldalrol; bstar: kulso nettoposzicio.
// =====================================================================================================
y_d = shd_c*c + shd_i*ii + shd_g*g;
d_E = y_d + sf_E*eta_m*(rer - tfin*ucr) - eps_ces*p_E - sf_E/(1-sf_E)*(v_F + ew_E*n_F);
d_D = y_d + sf_D*eta_m*(rer - tfin*ucr) - eps_ces*p_D - sf_D/(1-sf_D)*(v_F + ew_D*n_F);
d_L = y_d + sf_L*eta_m*(rer - tfin*ucr) - eps_ces*p_L - sf_L/(1-sf_L)*(v_F + ew_L*n_F);
mf = y_d - eta_m*(mw_E*(1-sf_E)+mw_D*(1-sf_D)+mw_L*(1-sf_L))*(rer - tfin*ucr) + v_F + n_F;
v_F = hx*v_F(-1) + (1-hx)*tmf*ucr;
n_F = (1-dx_x)*n_F(-1) + dx_x*entry_f*ucr;
x_E = hx*x_E(-1) - mu_x_E*pxf_E + (1-hx)*trd_E*ucr + e_x_ar;
x_D = hx*x_D(-1) - mu_x_D*pxf_D + (1-hx)*trd_D*ucr + e_x_ar;
x_L = hx*x_L(-1) - mu_x_L*pxf_L + (1-hx)*trd_L*ucr + e_x_ar;
xx = wx_E*x_E + wx_D*xD_t + wx_L*x_L;
n_xD = (1-dx_x)*n_xD(-1) + dx_x*entry_d*ucr;
xD_t = x_D + n_xD;
px = wx_E*(pxf_E + rer) + wx_D*(pxf_D + rer) + wx_L*(pxf_L + rer);
y  = sc*c + si*ii + sg*g + sx*xx - sm*(1-fsh)*im - sm*fsh*mf;
bstar = (1/beta)*bstar(-1) + sx*(px + xx) - (sm*(1-fsh)*(rer - timp*ucr + im) + sm*fsh*(rer - tfin*ucr + mf)) - fpay;
// =====================================================================================================
// 6. FISKALIS BLOKK (kozos blokk, redukalt alak RF0; minden tetel a negyedeves GDP aranyaban)
// rs: uj kibocsatasu hozam (a forint- es a devizaadossag fxsh-sulyos atlaga; az euroval a felar kap_x resze es a forint-euro res
// nem inflacios resze eltunik); rgn: eloretekinto hozam; rgef: az allomany atlagkamata (fokozatos atarazodas); bg: adossag.
// tax_debt: celpalyas adossagszabaly (rho_T simitas, phi_b adossagkorrekcio); a kamatmegtakaritas egyosszegu adocsokkentesként
// kerul vissza (tls). fpay: a kulfoldiek kamatjovedelme a kulso merlegben. pb ... bgy_ratio: riportvaltozok, nem hajtanak semmit.
// =====================================================================================================
rev_disc = eps_revenue;
ftrans   = eps_ftrans;
rs = r + kap_x*sov - fxsh*(1-uni)*r - (1-fxsh)*eurm*(gap_hx - gap_inf);
rgn = (1-rho_n)*rs + rho_n*rgn(+1);
rgef = rho_m*rgef(-1) + (1-rho_m)*rgn;
intg = bbar_g/pg*rgef(-1);
bg = qbar*bg(-1) + intg + qbar*bbar_x*dep - qbar*bbar_g*infl
     + sg*g + ftrans - tls;
gdp_price = sx*px - sm*rer;
tax_auto  = tax_ratio*tax_elasticity*(y + gdp_price);
tax_debt  = (1-tax_pause)*( rho_T*tax_debt(-1)
            + (1-rho_T)*(intg + qbar*bbar_x*dep - qbar*bbar_g*infl + sg*g + ftrans
                         + (qbar-1)*(bbar_g*(y(-1) + gdp_price(-1)) + debt_target(-1)) - tax_auto - rev_disc)
            + phi_b*(bg(-1) - (bbar_g*(y(-1) + gdp_price(-1)) + debt_target(-1))) );
tls       = tax_debt + tax_auto + rev_disc;
fpay = spbar/pg*thbar*bg(-1) + theta_f*intg - theta_dep*dep;
pb     = tls - sg*g - ftrans;
intexp = intg + bg(-1)*(rgbar-1)/pg;
bal    = pb - intexp;
dbg    = bg - bg(-1);
gvt    = qbar*bbar_x*dep - qbar*bbar_g*infl + bg(-1)*(qbar-1-(rgbar-1)/pg);
gainf  = -theta_f*intg;
dtrf   = (1-theta_f)*intg;
fsav   = -intg;
bgy    = bg/4;
bgy_ratio = (bg - bbar_g*(y + gdp_price))/4;
// =====================================================================================================
// 7. MONETARIS REZSIM ES KULSO ZARAS (uni = 0 forint, uni = 1 euro)
// Forint: Taylor-szabaly (JV) es UIP adossagrugalmas felarral (nu_b). Euro: a hazai kamat = az EKB kamata (0) + a felar zsov_eu
// resze + adossagrugalmas felar (nu_uni); dep = 0. A zsov_eu sulya (zd) a belepes utan rho_zd-vel lecseng.
// Rogzitett arfolyam a belepes elott (ufx = 1, uni = 0; a Tanacs dontesetol, a 11. negyedevtol): dep = 0, a hazai kamatot az UIP adja.
// =====================================================================================================
(1-ufx)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl - eps_r)
    + (ufx-uni)*(r - dep(+1) + nu_b*bstar - zsov_uip*sov - e_pr_ar)
    + uni*(r - zsov_eu*zd(-1)*sov + nu_uni*bstar) = 0;
(1-ufx)*(r - dep(+1) + nu_b*bstar - zsov_uip*sov - e_pr_ar) + ufx*dep = 0;
rer = rer(-1) + dep - infl;
zd = (1-uni) + uni*rho_zd*zd(-1);
// =====================================================================================================
// 8. SOKKFOLYAMATOK (JV, AR(1)); a determinisztikus euro-futasban nullak
// =====================================================================================================
a       = rho_a*a(-1) + eps_a;
e_x_ar  = rho_x*e_x_ar(-1) + eps_x;
e_c_ar  = rho_c*e_c_ar(-1) + eps_c;
e_w_ar  = rho_w*e_w_ar(-1) + eps_w;
e_i_ar  = rho_i*e_i_ar(-1) + eps_i;
e_pr_ar = rho_pr*e_pr_ar(-1) + eps_pr;
e_mx_ar = rho_mx*e_mx_ar(-1) + eps_mx;
g       = rho_g*g(-1) + eps_g;
end;
// =====================================================================================================
// AZ EURO-FORGATOKONYV. Kiindulas: forint-rezsim, nulla felarvaltozas. Belepes a 13. negyedevben (uni = eurm = 1);
// a szuveren felar 16 negyedev alatt -200 bp-tal (evi; negyedeves -0,005) csokken; a cegek felara ennek 0,5-szorosaval (-100 bp).
// Az arfolyam a Tanacs dontesetol (11.) rogzitett: ufx = 1 a 11. negyedevtol, uni = 1 a 13.-tol.
// Fokozatos hitelesseg (learnt_in): a bejelenteskor (1.) es az ERM II-ben (3.) a palya 45%-at, a Tanacs dontesetol (11.)
// 100%-at varjak; a vart rezsim mindig a tiszta euro, a hitelesseg a felarakon es a kereskedelmi csatornan (ucr) hat.
// =====================================================================================================
initval;
zd = 1;
sov = 0; uni = 0; ufx = 0;
ucr = 0;
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
endval;
zd = 0;
sov = -0.005*0.45; uni = 1; ufx = 1;
ucr = 0.45;
eurm = 0.45; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
steady;
shocks;
var uni; periods 1:12; values 0;
var ufx; periods 1:10; values 0;
var ucr; periods 1:12; values 0;
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (0.45*(-0.00025)) (0.45*(-0.0005)) (0.45*(-0.00075)) (0.45*(-0.001)) (0.45*(-0.00125)) (0.45*(-0.0015)) (0.45*(-0.00175)) (0.45*(-0.002)) (0.45*(-0.00225)) (0.45*(-0.0025)) (0.45*(-0.00275)) (0.45*(-0.003)) (0.45*(-0.0035)) (0.45*(-0.004)) (0.45*(-0.0045)) (0.45*(-0.005));
var eurm; periods 1:12; values 0;
end;
shocks(learnt_in=3);
var uni; periods 3:12; values 0;
var ufx; periods 3:10; values 0;
var ucr; periods 3:12; values 0;
var sov;
periods 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (0.45*(-0.00075)) (0.45*(-0.001)) (0.45*(-0.00125)) (0.45*(-0.0015)) (0.45*(-0.00175)) (0.45*(-0.002)) (0.45*(-0.00225)) (0.45*(-0.0025)) (0.45*(-0.00275)) (0.45*(-0.003)) (0.45*(-0.0035)) (0.45*(-0.004)) (0.45*(-0.0045)) (0.45*(-0.005));
var eurm; periods 3:12; values 0;
end;
endval(learnt_in=3);
sov = -0.005*0.45; uni = 1; ufx = 1; eurm = 0.45;
ucr = 0.45;
end;
shocks(learnt_in=11);
var uni; periods 11:12; values 0;
var ucr; periods 11:12; values 0;
var sov;
periods 11 12 13 14 15 16;
values (1*(-0.00275)) (1*(-0.003)) (1*(-0.0035)) (1*(-0.004)) (1*(-0.0045)) (1*(-0.005));
var eurm; periods 11:12; values 0;
end;
endval(learnt_in=11);
sov = -0.005*1; uni = 1; ufx = 1; eurm = 1;
ucr = 1;
end;
shocks(learnt_in=13);
var sov;
periods 13 14 15 16;
values (1*(-0.0035)) (1*(-0.004)) (1*(-0.0045)) (1*(-0.005));
end;
endval(learnt_in=13);
sov = -0.005*1; uni = 1; ufx = 1; eurm = 1;
ucr = 1;
end;
perfect_foresight_with_expectation_errors_setup(periods=400);
perfect_foresight_with_expectation_errors_solver;
