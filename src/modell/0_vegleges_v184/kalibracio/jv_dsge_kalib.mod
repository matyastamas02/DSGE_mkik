/*
 * jv_dsge_kalib.mod -- Samu v184 kozponti modelljenek MUNKAPELDANYA a kalibracios kornyezethez
 * ===================================================================================
 * NE SZERKESZD KEZZEL A MODELLT. Ez a fajl az eredeti/jv_dsge_kozponti.mod masolata (v184, sha256 d9e5d994...),
 * ket valtoztatassal:
 *   1. a nyers parameterertekek helyett:  @#include "parameterek.inc"   (a kalib_general.m irja a parameterek.csv-bol);
 *      a szarmaztatott kepletek az eredetivel azonosak, csak a bennuk keményen beirt konstansok kaptak nevet
 *      (zeta_atlag 0,233; mux_arany 2; tau_euro 0,03; theta_ker 5; ea_exp/ea_imp/ea_fin 0,586/0,533/0,6;
 *       felezes_H 20; thx_fx 0,968);
 *   2. a forgatokonyv-blokkok (initval ... endval(learnt_in=13)) helyett:  @#include "forgatokonyv.inc"
 *      (sov12, sov16, hiteles, t_erm, t_tan, t_bel a parameterek.csv-bol).
 * A modellblokk (model; ... end;) BETURE AZONOS az eredetivel -- ezt a fusttest (t75) ellenorzi.
 * A v184 oszloppal futtatva a palyak 1e-10-en belul az eredeti futas palyai (t75).
 * Futtatas: ne kozvetlenul, hanem a kalib_futtat.m-mel (az a gen/ mappaba masolja a valtozatokat).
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
// A kalibracios kornyezet kiegeszito skalarjai (a modellegyenletekben nem szerepelnek; a szarmaztatott kepletekben igen)
parameters zeta_atlag mux_arany tau_euro theta_ker ea_exp ea_imp ea_fin felezes_H thx_fx;
// =====================================================================================================
// NYERS PARAMETEREK: generalt fajl (kalib_general.m <- parameterek.csv). Kezzel ne ird.
// =====================================================================================================
@#include "parameterek.inc"
// =====================================================================================================
// SZARMAZTATOTT PARAMETEREK -- az eredeti v184 kepletei, ugyanabban a sorrendben
// =====================================================================================================
lam_p = (1-xi_p)*(1-beta*xi_p)/xi_p;
lam_x = (1-xi_x)*(1-beta*xi_x)/xi_x;
lam_w = (1-xi_w)*(1-beta*xi_w)/(xi_w*(1+theta_w*fii));
eps_qw = (1-delta)/(1/beta + efp_ss);
gam_nwx = omega_nw;
shd_c = sc/(sc+si+sg); shd_i = si/(sc+si+sg); shd_g = sg/(sc+si+sg);
wd_E = om_E*(1-phi_E)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));   // hazai ertekesitesi sulyok
wd_D = om_D*(1-phi_D)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wd_L = om_L*(1-phi_L)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wx_E = om_E*phi_E/(om_E*phi_E+om_D*phi_D+om_L*phi_L);                   // exportsulyok
wx_D = om_D*phi_D/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
wx_L = om_L*phi_L/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
// Konzisztens allandosult allapot (SSKONZ): a tokehanyad atlaga ZETABAR, a koztes import aranya a GDP-azonossage
// Konzisztens allandosult allapot (SSKONZ): a tokehanyad atlaga zeta_atlag (eredetiben 0.233), a koztes import aranya a GDP-azonossagbol
kz_ss  = zeta_atlag*(om_E+om_D+om_L)/(om_E*zeta_E + om_D*zeta_D + om_L*zeta_L);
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
mu_x_L = mu_x/(mux_arany*(wx_E + wx_D) + wx_L);   // tipusonkenti exportrugalmassag: KKV = mux_arany * nagyvallalat (eredetiben 2)
mu_x_E = mux_arany*mu_x_L;
mu_x_D = mux_arany*mu_x_L;
// --- Az euro kereskedelmi csatornaja, koltsegek alak: euroovezeti resz * tau/theta (eredetiben 0,006)
// A keresleteltolasos alak parameterei (trd, entry_d, tmf, entry_f) ebben a beallitasban nullak (az eredetivel azonosan).
trd = 0.586*0*(1-0.25);
trd_E = trd*mu_x_E/mu_x; trd_D = trd*mu_x_D/mu_x; trd_L = trd*mu_x_L/mu_x;
entry_d = 0.586*0*0.25/wx_D;
dx_x = 0.025;
timp = ea_imp*tau_euro/theta_ker;
texp = ea_exp*tau_euro/theta_ker;
tfin = ea_fin*tau_euro/theta_ker;
tmf = 0.6*0*(1-0.25);
entry_f = 0.6*0*0.25;
ew_E = 1/(mw_E + mw_D); ew_D = ew_E; ew_L = 0;
// --- Fiskalis blokk
bbar_h = (1-fxsh)*bbar_g; bbar_x = fxsh*bbar_g;
pg = pibar*gambar; qbar = rgbar/pg; spbar = rgbar - 1/beta;
phi_b = qbar - 2^(-1/felezes_H);                 // a res felezesi ideje felezes_H negyedev (eredetiben 20)
thbar = theta_h*(1-fxsh) + thx_fx*fxsh;          // a devizaadossag kulfoldi resze thx_fx (eredetiben 0.968)
theta_dep = theta_h*bbar_h/(beta*pg);
// --- Riport (nem hajt semmit)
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
// AZ EURO-FORGATOKONYV: generalt fajl (kalib_general.m <- parameterek.csv: sov12 sov16 hiteles t_erm t_tan t_bel).
// =====================================================================================================
@#include "forgatokonyv.inc"
perfect_foresight_with_expectation_errors_setup(periods=400);
perfect_foresight_with_expectation_errors_solver;
