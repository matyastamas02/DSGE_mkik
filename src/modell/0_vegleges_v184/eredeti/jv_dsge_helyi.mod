/*
 * jv_dsge_helyi.mod -- az euro hatasa a magyar vallalattipusokra (exportalo KKV, belpiaci KKV, nagyvallalat)
 * =========================================================================================================
 * Alap: Jakab Z. - Vilagi B. (2008): An estimated DSGE model of the Hungarian economy, MNB WP 2008/9 (a tovabbiakban JV),
 * harom vallalattipusra bontva, BGG-fele penzugyi gyorsitoval tipusonkent, kozos fiskalis blokkal es rezsimfuggo monetaris
 * blokkal (forint / euro). Lineáris modell, negyedeves, a valtozok elteresek a kiindulo (euro nelkuli) palyatol.
 *
 * Felepites (a modellblokk szakaszai):
 *   1. haztartasok (JV)                       5. kereslet, kulkereskedelem, kulso merleg
 *   2. toke es penzugyi gyorsito tipusonkent  6. fiskalis blokk
 *   3. termeles tipusonkent (JV)              7. monetaris rezsim es kulso zaras
 *   4. arak es berek (JV)                     8. sokkfolyamatok
 *
 * Az euro a modellben (forgatokonyv, SCENARIO=1): a 13. negyedevtol uni = 1 (kozos penz); a szuveren felar 16 negyedev alatt
 * 200 bp-tal csokken (sov); a cegek felara ennek a palyanak az utemeben osszesen 100 bp-tal csokken: 35 bp szuveren athatas
 * (tsov 0,175) es 65 bp devizapremium (tdpr, v178). A banki felar palyaja (bank, -45 bp) megmaradt, de az athatasa 0 (TBANK,
 * v178: a hat euro-belepo adata szerint a banki felar nem csokkent); a kereskedelmi csatorna (TRADE) a belepestol
 * hat; a hitelesseg fokozatos (CRED: a bejelenteskor 45%, a Tanacs donteseig 45%, utana 100%). A nevleges arfolyam a Tanacs
 * dontesetol (11. negyedev) rogzitett (ufx, v184).
 *
 * Futtatas (Dynare 6-7):  dynare jv_dsge_helyi                                               -> v13-szerkezet
 *                         dynare jv_dsge_helyi -DTRADE=2 -DZDEC=1 -DZUIP=0.278 -DZEU=0.278   -> helyi kozponti eset (v153)
 * Kapcsolok (alapertek): TRADE (1; 0 = nincs, 2 = koltsegek), TAU (0.03), EXPR (2), EXPEL, XLT (0: ket idotavu export ki),
 *   CRED (1), CREDR (1), ZUIP / ZEU (nincs megadva = 0), ZDEC (0), RHOZ (0.9), NUB (0.002), NUUNIX (0.001), RF0 (1),
 *   DPRK (0.65: devizapremium a cegek felaraban, eves pp), TBANK (0: banki felar athatasa; v164: 0.45),
 *   UFXT (11: az arfolyam rogzitesenek negyedeve; 13 = v178), CONV / CONVT / CONVL (nevleges arfolyamugras, alap 0),
 *   ACC (1: KKV hitelhozzaferes, B-forma; ACCMUE 0.0051, ACCMUD 0.0116, RHOACC 0.85), TSCEN (3), TSOVX, EPSCES (6), EFPSS (0.005: BGG allandosult felar, ebbol eps_qw), SOVG, ADOSCEL, SZOCHO, SIGW, STOCH, VALSAG, BIZBER / CHIBGG (kiserleti), SCENARIO (1; 4 = nulla
 *   sokk, ellenorzo eset), HORIZON (400).
 * A tisztitas (codex/tisztitas_v155) a v154-fajlbol keszult: a hitelhozzaferesi margo (szorzoja 0 volt) es a vertikalis kapcsolat
 * (sulya 0,0001 volt) kikerult, a munkasulyok osszege 1, a k es az ii tokesulyokkal aggregal; az egyenletek szovege egyebkent
 * valtozatlan.
 */

// v178: a devizapremium (DPRK, eves szazalekpont a szuveren athatas folott; alap 0,65, igy a cegek felara osszesen 100 bp-tal
//   csokken) es a banki felar athatasa (TBANK; alap 0, a v164-ben 0,45).
// v184: az arfolyam rogzitese (ufx) a Tanacs dontesetol, a 11. negyedevtol (-DUFXT=k; 13 = a belepessel egyutt, bitre a v178;
//   3 = az ERM II-tol). Rogzitett arfolyam es forint mellett a hazai kamatot az UIP adja, nem a Taylor-szabaly. Forras: a kilenc
//   euro-belepo (2007-2026) arfolyama a dontes utan mar az atvaltasi arfolyamon allt (v182).
//   -DCONV=x -DCONVT=t -DCONVL=k: a nevleges arfolyam x log-egysegnyi ugrasa a t. negyedevben, a k. negyedevben ismertte valva
//   (erzekenyseg: kozeparfolyam +-5% az ERM II-be lepeskor: -DUFXT=3 -DCONV=0.05 -DCONVT=3 -DCONVL=3).
@#ifndef UFXT
  @#define UFXT = 11
@#endif
@#ifndef CONVT
  @#define CONVT = 13
@#endif
@#ifndef CONV
  @#define CONV = 0
@#endif
@#ifndef CONVL
  @#define CONVL = 11
@#endif
@#ifndef DPRK
  @#define DPRK = 0.65
@#endif
@#ifndef TBANK
  @#define TBANK = 0
@#endif
@#ifndef XLT
  @#define XLT = 0
@#endif
@#ifndef RHOS
  @#define RHOS = 0.95
@#endif

@#ifndef BIZBER
  @#define BIZBER = 0
@#endif
@#ifndef BIZB
  @#define BIZB = 0.582
@#endif

@#if BIZBER == 1 || BIZBER == 3
  @#define IIB = "(bizb*ii)"
@#else
  @#define IIB = "ii"
@#endif
@#if BIZBER >= 2
  @#define KBZ = "bizb*"
@#else
  @#define KBZ = ""
@#endif
@#ifndef CHIBGG
  @#define CHIBGG = 0
@#endif
@#ifndef SF_E
  @#define SF_E = 0.4632
@#endif
@#ifndef SF_D
  @#define SF_D = 0.2806
@#endif
@#ifndef SF_L
  @#define SF_L = 0.3841
@#endif
@#ifndef ETAM
  @#define ETAM = 1.0
@#endif
@#ifndef FSH
  @#define FSH = 0.2817
@#endif
@#ifndef EXPR
  @#define EXPR = 2
@#endif
@#ifndef TRADE
  @#define TRADE = 1
@#endif
@#ifndef TAU
  @#define TAU = 0.03
@#endif
@#ifndef SENT
  @#define SENT = 0.25
@#endif
@#ifndef EAX
  @#define EAX = 0.586
@#endif
@#ifndef EAMI
  @#define EAMI = 0.533
@#endif
@#ifndef EAMF
  @#define EAMF = 0.600
@#endif
@#ifndef DXX
  @#define DXX = 0.025
@#endif
@#ifndef CRED
  @#define CRED = 1
@#endif
@#ifndef P1
  @#define P1 = 0.45
@#endif
@#ifndef P2
  @#define P2 = 0.45
@#endif
@#ifndef P3
  @#define P3 = 1
@#endif

@#ifndef CREDR
  @#define CREDR = 1
@#endif
@#if CRED == 0
  @#define CREDR = 0
@#endif

@#ifndef ZDEC
  @#define ZDEC = 0
@#endif
@#ifndef RHOZ
  @#define RHOZ = 0.9
@#endif
@#if ZDEC == 1
  @#define ZDT = "zd(-1)*"
  @#define ZD0 = "zd = 1;"
  @#define ZD1 = "zd = 0;"
@#else
  @#define ZDT = ""
  @#define ZD0 = ""
  @#define ZD1 = ""
@#endif

@#ifndef EFPSS
  @#define EFPSS = 0.005
@#endif
@#ifndef SCENARIO
  @#define SCENARIO = 1
@#endif
@#ifndef VALSAG
  @#define VALSAG = 0
@#endif
@#ifndef VTC
  @#define VTC = 25
@#endif
@#ifndef VPEAK
  @#define VPEAK = 340
@#endif
@#if VALSAG == 1 && SCENARIO != 1 && (SCENARIO != 4)
  @#error "A -DVALSAG=1 csak SCENARIO=1 (euro) vagy SCENARIO=4 (euro nelkul) mellett hasznalhato."
@#endif
@#if SCENARIO == 1
  @#define VBASE = -0.005
@#else
  @#define VBASE = 0
@#endif
@#if CRED == 1 && CREDR == 0
  @#error "A regi CRED (CREDR=0) kivetve: a P-vel sulyozott rezsim vegallapota hatarozatlan (v139). -DCREDR=1 vagy 2."
@#endif
@#if CREDR == 1
  @#define UCR = "ucr"
  @#define UV1 = 1
  @#define UV2 = 1
  @#define UV3 = 1
@#elseif CREDR == 2
  @#define UCR = "ucr"
  @#define UV1 = 0
  @#define UV2 = 0
  @#define UV3 = 1
@#else
  @#define UCR = "uni"
  @#define UV1 = P1
  @#define UV2 = P2
  @#define UV3 = P3
@#endif
  @#define XPE = "pxf_E"
  @#define XPD = "pxf_D"
  @#define XPL = "pxf_L"
@#if EXPR != 1
  @#define MUXE = "mu_x_E"
  @#define MUXD = "mu_x_D"
  @#define MUXL = "mu_x_L"
@#else
  @#define MUXE = "mu_x"
  @#define MUXD = "mu_x"
  @#define MUXL = "mu_x"
@#endif
@#ifndef ACC
  @#define ACC = 1
@#endif
@#ifndef ACCMUE
  @#define ACCMUE = 0.0051
@#endif
@#ifndef ACCMUD
  @#define ACCMUD = 0.0116
@#endif
@#ifndef RHOACC
  @#define RHOACC = 0.85
@#endif
@#ifndef GVISSZA
  @#define GVISSZA = 0
@#endif
@#ifndef TFPV
  @#define TFPV = 0
@#endif
@#ifndef IMPC
  @#define IMPC = 0
@#endif
@#ifndef XIM
  @#define XIM = 0.5
@#endif
@#ifndef VTHM
  @#define VTHM = 0
@#endif
@#if IMPC == 1
  @#define RM = "pmr"
@#else
  @#define RM = "rer"
@#endif
@#if TRADE >= 1
  @#define TRDXE = " + (1-hx)*trd_E*" + UCR
  @#define TRDXD = " + (1-hx)*trd_D*" + UCR
  @#define TRDXL = " + (1-hx)*trd_L*" + UCR
  @#define XDT = "xD_t"
  @#define PIM = "(" + RM + " - timp*" + UCR + ")"
  @#define IMPTE = " - sf_E/(1-sf_E)*(v_F + ew_E*n_F)"
  @#define IMPTD = " - sf_D/(1-sf_D)*(v_F + ew_D*n_F)"
  @#define IMPTL = " - sf_L/(1-sf_L)*(v_F + ew_L*n_F)"
  @#define MFT = " + v_F + n_F"
  @#if TRADE == 2
    @#define IMTAG = "sm*(1-fsh)*(" + RM + " - timp*" + UCR + " + im) + sm*fsh*(" + RM + " - tfin*" + UCR + " + mf)"
  @#else
    @#define IMTAG = "sm*(1-fsh)*(" + RM + " - timp*" + UCR + " + im) + sm*fsh*(" + RM + " + mf)"
  @#endif
@#else
  @#define TRDXE = ""
  @#define TRDXD = ""
  @#define TRDXL = ""
  @#define XDT = "x_D"
  @#define PIM = RM
  @#define IMPTE = ""
  @#define IMPTD = ""
  @#define IMPTL = ""
  @#define MFT = ""
    @#define IMTAG = "sm*(1-fsh)*(" + RM + " + im) + sm*fsh*(" + RM + " + mf)"
@#endif

@#if TRADE == 2
  @#define TCX = " - texp*" + UCR
  @#define RERF = "(" + RM + " - tfin*" + UCR + ")"
  @#define YXE = "(x_E - texp*" + UCR + ")"
  @#define YXD = "(" + XDT + " - texp*" + UCR + ")"
  @#define YXL = "(x_L - texp*" + UCR + ")"
@#else
  @#define TCX = ""
  @#define RERF = RM
  @#define YXE = "x_E"
  @#define YXD = XDT
  @#define YXL = "x_L"
@#endif
@#ifndef TAUD
  @#define TAUD = 0
@#endif
@#ifndef THETA
  @#define THETA = 5
@#endif

@#ifndef STOCH
  @#define STOCH = 0
@#endif
@#ifndef UNIV
  @#define UNIV = 0
@#endif
@#ifndef KOZOS
  @#define KOZOS = 0
@#endif
@#ifndef SDG
  @#define SDG = 0
@#endif

@#ifndef PHIYT
  @#define PHIYT = 0
@#endif

@#ifndef SOVSH
  @#define SOVSH = 0
@#endif
@#ifndef RHOSV
  @#define RHOSV = 0.919
@#endif
@#ifndef SDSOV
  @#define SDSOV = 0.000715
@#endif
@#ifndef ECBR
  @#define ECBR = 0
@#endif
@#ifndef PHIE
  @#define PHIE = 0.0625
@#endif
@#if STOCH == 1 && SOVSH == 1
  @#define SOVT = "(sov + sovs)"
  @#define SOVTL = "(sov(-1) + sovs(-1))"
@#else
  @#define SOVT = "sov"
  @#define SOVTL = "sov(-1)"
@#endif
@#if STOCH == 1 && ECBR == 1
  @#define RECB = " - recb"
@#else
  @#define RECB = ""
@#endif
@#ifndef SDMX
  @#define SDMX = 0.02182
@#endif
@#if STOCH == 1
  @#define MXS = " + e_mx_ar"
@#else
  @#define MXS = ""
@#endif
@#if STOCH == 1 && PHIYT != 0
  @#define TYG = " - (1-gam_i)*phi_yt*y"
@#else
  @#define TYG = ""
@#endif

@#ifndef HORIZON
  @#define HORIZON = 400
@#endif

@#ifndef TSCEN
  @#define TSCEN = 3
@#endif
@#ifndef EPSCES
  @#define EPSCES = 6.0
@#endif

@#ifndef OMEGANW
  @#define OMEGANW = 0.95
@#endif

@#ifndef SOVG
  @#define SOVG = 0
@#endif
@#ifndef PHISG
  @#define PHISG = 3.8
@#endif
@#ifndef ADOSCEL
  @#define ADOSCEL = 0
@#endif
@#if SOVG == 1
  @#define SOVT = "(" + SOVT + " + sovg)"
  @#define SOVTL = "(" + SOVTL + " + sovg(-1))"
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
  @#define KAPX = 0.38
@#endif
@#ifndef GAPHX
  @#define GAPHX = 0.0031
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

@#ifndef RF0
  @#define RF0 = 1
@#endif
@#ifndef RHON
  @#define RHON = 0.958462
@#endif
@#ifndef RHOM
  @#define RHOM = 0.939570
@#endif
@#ifndef THETAF
  @#define THETAF = 0.344700
@#endif
@#ifndef ZETABAR
  @#define ZETABAR = 0.233
@#endif
@#ifndef SZOCHO
  @#define SZOCHO = 0
@#endif
@#ifndef SZD
  @#define SZD = 1
@#endif
@#if SZOCHO == 1
  @#define SZK = "(1-sz_debt)*"
@#else
  @#define SZK = ""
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
  @#define SBKE = "sb_E*("
  @#define SBKD = "sb_D*("
  @#define SBKL = "sb_L*("
  @#define SBKC = ")"
@#ifndef SIGW
  @#define SIGW = -1
@#endif
@#ifndef NUB
  @#define NUB = 0.002
@#endif
@#ifndef EXPEL
  @#define EXPEL = -1
@#endif
@#if SIGW > 0
  @#define SIGWT = "sig_w"
@#else
  @#define SIGWT = "sigma"
@#endif
@#ifndef RHOT
  @#define RHOT = 0.5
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

var
    // 1. haztartasok, aggregatumok
    c_o c_no c ii k
    // 2-3. tipusonkent: toke, beruhazas, tokeertek, hozam, felar, nettovagyon, berleti dij, kompozit ar, hatarkoltseg, tenyezok, kibocsatas
    k_E i_E q_E ret_E efp_E nw_E rk_E wz_E mc_E z_E l_E y_E
    k_D i_D q_D ret_D efp_D nw_D rk_D wz_D mc_D z_D l_D y_D
    k_L i_L q_L ret_L efp_L nw_L rk_L wz_L mc_L z_L l_L y_L
@#if ACC == 1
    // KKV hitelhozzaferes (B-forma): BGG-felar es a hitelhez juto cegek tokesulya
    efpA_E efpA_D acc_E acc_D
@#endif
    ll im
    // 4. arak, berek
    w piw infl px
    p_E p_D p_L pi_E pi_D pi_L
    pxf_E pxf_D pxf_L pixf_E pixf_D pixf_L
    // 5. kereslet, kulkereskedelem, kulso merleg
    y_d d_E d_D d_L mf x_E x_D x_L xx y bstar
@#if TRADE >= 1
    n_xD xD_t v_F n_F
@#endif
@#if XLT > 0
    xs_E xs_D xs_L
@#endif
    // 6. fiskalis blokk (pb ... bgy_ratio: riport)
@#if RF0 == 1
    rs rgn rgef intg
@#else
    rsh rsx rgh rgx rgeh rgex inth intx
@#endif
    bg tax_auto tax_debt tls fpay ftrans rev_disc gdp_price
    pb intexp bal dbg gvt gainf dtrf fsav bgy bgy_ratio
@#if SOVG == 1
    sovg
@#endif
@#if SZOCHO == 1
    szw wf
@#endif
    // 7. monetaris rezsim, arfolyam
    r dep rer
@#if IMPC == 1
    pmr pim_inf
@#endif
@#if ZDEC == 1
    zd
@#endif
@#if TFPV != 0
    atf
@#endif
    // 8. sokkok
    a g e_c_ar e_x_ar e_w_ar e_i_ar e_pr_ar e_mx_ar
@#if STOCH == 1 && SOVSH == 1
    sovs
@#endif
@#if STOCH == 1 && ECBR == 1
    recb
@#endif
;

varexo
    sov bank uni dconv ufx
@#if CREDR >= 1 && TRADE >= 1
    ucr
@#endif
    eps_a eps_x eps_c eps_md eps_mx eps_w eps_i eps_q eps_r eps_pr eps_g
    eurm tax_pause eps_revenue eps_ftrans debt_target

@#if STOCH == 1 && SOVSH == 1
    eps_sov
@#endif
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
@#if ACC == 1
    mu_acc_E mu_acc_D rho_acc lambda_acc_E lambda_acc_D
@#endif
    sb_E sb_D sb_L tsov_E tsov_D tsov_L tbank_E tbank_D tbank_L tdpr eps_ces
    // makrosulyok es szarmaztatott sulyok
    sc si sg sx sm shd_c shd_i shd_g
    wd_E wd_D wd_L wx_E wx_D wx_L shm_E shm_D shm_L kw_E kw_D kw_L
    kz_ss ka_ss impq_ss sf_E sf_D sf_L mw_E mw_D mw_L eta_m fsh
@#if EXPR != 1
    mu_x_E mu_x_D mu_x_L
@#endif
@#if TRADE >= 1
    trd trd_E trd_D trd_L entry_d dx_x timp tmf entry_f ew_E ew_D ew_L
@#endif
@#if TRADE == 2
    texp tfin
@#endif
    rho_s
    // kulso zaras, euro
    nu_b nu_uni zsov_eu zsov_uip
    // fiskalis blokk
    bbar_g bbar_h bbar_x fxsh rgbar pibar gambar pg qbar spbar phi_b rho_T
@#if RF0 == 1
    rho_n rho_m theta_h theta_f theta_dep thbar
@#else
    rho_nh rho_nx rho_mh rho_mxg theta_h theta_x thbar
@#endif
    kap_x gap_hx gap_inf tax_ratio tax_elasticity tax_cash rev_cash
@#if SOVG == 1
    phi_sg
@#endif
@#if ADOSCEL != 0
    tg_c
@#endif
@#if SZOCHO == 1
    sz_debt wlc
@#endif
@#if SIGW > 0
    sig_w
@#endif
    bizb
@#if STOCH == 1 && PHIYT != 0
    phi_yt
@#endif
@#if STOCH == 1 && SOVSH == 1
    rho_sv
@#endif
@#if STOCH == 1 && ECBR == 1
    rho_e phi_e
@#endif
@#if IMPC == 1
    xi_m vth_m lam_m
@#endif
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
@#if EXPEL > 0
mu_x = @{EXPEL}*(1-hx);                              // -DEXPEL: a hosszu tavu aggregalt exportrugalmassag felulirasa
@#endif
gam_i = 0.761; phi_pi = 1.379;                       // Taylor-szabaly (forint-ag)
// A tokehozam BGG-definiciojabol (Bernanke-Gertler-Gilchrist 1999): R^k_t = [r^k_t + (1-delta)*Q_t] / Q_{t-1}.
// Q = 1 korul linearizalva: ret = (r^k_ss/R^k_ss)*rk + ((1-delta)/R^k_ss)*q - q(-1), tehat eps_qw = (1-delta)/R^k_ss,
// ahol az allandosult tokehozam R^k_ss = 1/beta + efp_ss (a biztonsagos realkamat plusz a kulso finanszirozasi felar).
// efp_ss: BGG (1999) allandosult felara, evi 200 bp = negyedevente 0,005 (-DEFPSS). A korabbi rogzitett 0,96 evi 221 bp-nak felel meg.
efp_ss = @{EFPSS};
eps_qw = (1-delta)/(1/beta + efp_ss);               // = 0,9605
omega_nw = @{OMEGANW}; gam_nwx = omega_nw;           // nettovagyon-perzisztencia (BGG-tuleles * R)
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
@#if CHIBGG == 1
chi_E = 0.050; chi_D = 0.045; chi_L = 0.042;         // -DCHIBGG: a csapat BGG-szerzodesbol szamolt erteke (kiserleti)
@#endif
psi_E = 8.0; psi_D = 8.43; psi_L = 13.0;             // beruhazasi igazitasi koltseg
lev_E = 1 + (1.8531 - 1)*@{LVE};                     // tokeattetel a kamatozo adossagra (LEVKAM): 1 + (eszkoz/sajat toke - 1)
lev_D = 1 + (1.7389 - 1)*@{LVD};                     //   * a kotelezettsegek kamatozo resze (Opten, v94/v103)
lev_L = 1 + (2.2486 - 1)*@{LVL};
sb_E = @{SBE}; sb_D = @{SBD}; sb_L = @{SBL};         // a hiteles cegek tokearanya (Opten, v100)
@#if TSCEN == 1
tsov_E = 0.25; tsov_D = 0.25; tsov_L = 0.10;         // felar-atgyuruzes: sav, KKV erosebb
tbank_E = 0.60*@{TBANK}/0.45; tbank_D = 0.60*@{TBANK}/0.45; tbank_L = 0.30*@{TBANK}/0.45;   // v178: TBANK-arányos
@#elseif TSCEN == 2
tsov_E = 0.10; tsov_D = 0.10; tsov_L = 0.25;         // sav, nagyvallalat erosebb
tbank_E = 0.30*@{TBANK}/0.45; tbank_D = 0.30*@{TBANK}/0.45; tbank_L = 0.60*@{TBANK}/0.45;   // v178: TBANK-arányos
@#else
tsov_E = 0.175; tsov_D = 0.175; tsov_L = 0.175;      // kozponti: tipusonkent azonos (horvat belepes, MNB; v123)
tbank_E = @{TBANK}; tbank_D = @{TBANK}; tbank_L = @{TBANK};   // v178: 0, a banki felar a hat belepo adata szerint nem csokkent (v172)
@#endif
@#ifdef TSOVX
tsov_E = @{TSOVX}; tsov_D = @{TSOVX}; tsov_L = @{TSOVX};
@#endif
tdpr = @{DPRK}/2;                                    // v178: devizapremium a cegek felaraban, a sov palyajaval aranyosan (DPRK eves pp; v173-v177)
eps_ces = @{EPSCES};
@#if ACC == 1
// KKV hitelhozzaferes (B-forma, Asztalos A. osszeteteles levezetese; GitHub v12 ACCFORM=1): a tipus tokejenek acc_j resze hitelhez
// juto cegeknel van; a hitelkorlatos cegek belso forrasa mu_j-vel dragabb (a korlatossag ara, negyedeves).
mu_acc_E = @{ACCMUE}; mu_acc_D = @{ACCMUD};       // merve: Opten, t163k (a hitelkorlatos es a hitelhez juto KKV-k forraskoltseg-kulonbsege)
rho_acc = @{RHOACC};                               // perzisztencia: modellalapertek, horgonyzatlan (a 0,9673 Opten-ertek csak leiro, erzekenyseg)
lambda_acc_E = 2.0; lambda_acc_D = 2.5;           // a hozzaferes erzekenysege a BGG-felarra (v07), horgonyzatlan
@#endif                                 // helyettesites a tipusok kozott (forras nelkul, sav 3-10)

// --- 3. GDP-felhasznalasi sulyok (KSH, 2015-2024) es szarmaztatott sulyok -----------------------------------------------
sc = 0.497; si = 0.267; sg = 0.203; sx = 0.829; sm = 0.796;
shd_c = sc/(sc+si+sg); shd_i = si/(sc+si+sg); shd_g = sg/(sc+si+sg);
sf_E = @{SF_E}; sf_D = @{SF_D}; sf_L = @{SF_L};      // import a tipus hazai piacan (OECD ICIO 2017-2022, Opten-sulyokkal; t148)
eta_m = @{ETAM}; fsh = @{FSH};                       // Armington-rugalmassag; a vegso termek resze a teljes importban (ICIO)
wd_E = om_E*(1-phi_E)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));   // hazai ertekesitesi sulyok
wd_D = om_D*(1-phi_D)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wd_L = om_L*(1-phi_L)/(om_E*(1-phi_E)+om_D*(1-phi_D)+om_L*(1-phi_L));
wx_E = om_E*phi_E/(om_E*phi_E+om_D*phi_D+om_L*phi_L);                   // exportsulyok
wx_D = om_D*phi_D/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
wx_L = om_L*phi_L/(om_E*phi_E+om_D*phi_D+om_L*phi_L);
// Konzisztens allandosult allapot (SSKONZ): a tokehanyad atlaga ZETABAR, a koztes import aranya a GDP-azonossage
kz_ss  = @{ZETABAR}*(om_E+om_D+om_L)/(om_E*zeta_E + om_D*zeta_D + om_L*zeta_L);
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
@#if EXPR != 1
mu_x_L = mu_x/(@{EXPR}*(wx_E + wx_D) + wx_L);      // tipusonkenti exportrugalmassag: KKV = EXPR * nagyvallalat (Berthou-Dhyne 2018),
mu_x_E = @{EXPR}*mu_x_L;                            //   az aggregatum (wx-sulyos atlag) a JV-ertek
mu_x_D = @{EXPR}*mu_x_L;
@#endif

// --- 4. Az euro kereskedelmi csatornaja (TRADE; tau: Polak 2019, euroovezeti reszek: Eurostat 2025) -----------------------
@#if TRADE == 2
  @#ifdef TC
    @#define TCV = TC
  @#else
    @#define TCV = TAU/THETA
  @#endif
  @#define TDV = TAUD
@#else
  @#define TDV = TAU
@#endif
@#if TRADE >= 1
trd = @{EAX}*@{TDV}*(1-@{SENT});                    // keresleteltolas a meglevo exportoroknel
@#if EXPR != 1
trd_E = trd*mu_x_E/mu_x; trd_D = trd*mu_x_D/mu_x; trd_L = trd*mu_x_L/mu_x;
@#else
trd_E = trd; trd_D = trd; trd_L = trd;
@#endif
entry_d = @{EAX}*@{TDV}*@{SENT}/wx_D;               // uj KKV-exportorok (a tau SENT resze)
dx_x = @{DXX};
@#if TRADE == 2
timp = @{EAMI}*@{TCV};                              // koltsegek: tau/theta (Head-Mayer 2014) az export, a koztes es a vegso import aran
texp = @{EAX}*@{TCV};
tfin = @{EAMF}*@{TCV};
@#else
timp = @{EAMI}*@{TAU}*(1-@{SENT})/(mu_x/(1-hx));
@#endif
tmf = @{EAMF}*@{TDV}*(1-@{SENT});                   // a kulfoldi termelok szimmetrikus elonye a hazai piacon
entry_f = @{EAMF}*@{TDV}*@{SENT};
ew_E = 1/(mw_E + mw_D); ew_D = ew_E; ew_L = 0;
@#endif
rho_s = @{RHOS};                                    // -DXLT: a ket idotavu exportkereslet atmenete

// --- 5. Kulso zaras es az euro felarcsatornai --------------------------------------------------------------------------
@#ifndef NUUNIX
  @#define NUUNIX = 0.001
@#endif
nu_b = @{NUB}; nu_uni = @{NUUNIX};                  // adossagrugalmas felar: forint / euro (sajat EU-panelbecsles, v116)
zsov_eu = 0; zsov_uip = 0;                          // v13: a szuveren felar nem hat a hazai kamatra
@#ifdef ZUIP
zsov_uip = @{ZUIP};                                 // v14: a felar resze az UIP-ban (belepes elott)
@#endif
@#ifdef ZEU
zsov_eu = @{ZEU};                                   // v14: a felar resze az euro-agi kamatban (ZDEC=1: lecsengo)
@#endif

// --- 6. Fiskalis blokk (AKK 2025-2026; RF0 parameterei a reszletes blokk kamatpalyajahoz illesztve, v138) -------------------
bbar_g = @{BBARK}; fxsh = @{FXSH};                  // adossag a negyedeves GDP egysegeben (69% eves GDP); devizaarany
bbar_h = (1-fxsh)*bbar_g; bbar_x = fxsh*bbar_g;
rgbar = 1.013; pibar = 1.006192; gambar = 1.004963; // brutto atlagkamat, trendinflacio, trendnovekedes (negyedeves)
pg = pibar*gambar; qbar = rgbar/pg; spbar = rgbar - 1/beta;
phi_b = qbar - 2^(-1/@{FELEZES});                   // adossagkorrekcio: a res felezesi ideje FELEZES negyedev
rho_T = @{RHOT};
@#if RF0 == 1
rho_n = @{RHON}; rho_m = @{RHOM}; theta_h = @{THETAH}; theta_f = @{THETAF};
thbar = theta_h*(1-fxsh) + @{THETAX}*fxsh;          // a kulfoldiek altal tartott resz (forint / deviza)
theta_dep = theta_h*bbar_h/(beta*pg);
@#else
rho_nh = @{RHONH}; rho_nx = @{RHONX}; rho_mh = @{RHOMH}; rho_mxg = @{RHOMX};
theta_h = @{THETAH}; theta_x = @{THETAX};
thbar = theta_h*(1-fxsh) + theta_x*fxsh;
@#endif
kap_x = @{KAPX}; gap_hx = @{GAPHX}; gap_inf = @{GAPINF};   // a -200 bp felbontasa (v88): kozos resz; forint-euro res; inflacios resze
tax_ratio = @{TAXRATIO}; tax_elasticity = 1;
tax_cash = @{TAXCASH}; rev_cash = @{TAXCASH};       // a teher likviditaskorlatos haztartasra juto hanyada (sav 0-0,5)
@#if SOVG == 1
phi_sg = @{PHISG}*0.0025;
@#endif
@#if ADOSCEL != 0
tg_c = -@{ADOSCEL}*0.04;
@#endif
@#if SZOCHO == 1
sz_debt = @{SZD};
wlc = (sc+si+sg+sx)*(om_E*(1-zeta_E)*aa_E + om_D*(1-zeta_D)*aa_D + om_L*(1-zeta_L)*aa_L)/(om_E+om_D+om_L);
@#endif
@#if SIGW > 0
sig_w = @{SIGW};
@#endif
bizb = @{BIZB};

// --- 7. Sztochasztikus osszevetes (STOCH) -----------------------------------------------------------------------------
@#if STOCH == 1 && PHIYT != 0
phi_yt = @{PHIYT};
@#endif
@#if STOCH == 1 && SOVSH == 1
rho_sv = @{RHOSV};
@#endif
@#if STOCH == 1 && ECBR == 1
rho_e = 0.9; phi_e = @{PHIE};
@#endif

@#if IMPC == 1
xi_m = @{XIM}; vth_m = @{VTHM};                    // ragados importar (v159): Calvo es indexalas, sav
lam_m = (1-xi_m)*(1-beta*xi_m)/xi_m;
@#endif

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
c_no = w + ll - tax_cash*(@{SZK}tax_debt + tax_auto)/(om_no*sc)
       - rev_cash*rev_disc/(om_no*sc) + ftrans/(om_no*sc);
c = (1-om_no)*c_o + om_no*c_no;

// =====================================================================================================
// 2. TOKE ES PENZUGYI GYORSITO TIPUSONKENT (BGG, JV-alak; E = exportalo KKV, D = belpiaci KKV, L = nagyvallalat)
// ret_j: a toke hozama (berleti dij es tokeerteknyereseg); arbitrazs: E ret_j(+1) = r - E infl(+1) + efp_j.
// efp_j: kulso finanszirozasi felar = BGG-tag (chi_j * tokeattetel) + a felar atgyuruzese a hiteles cegekre.
//   A felar s = tsov_j*sov + tbank_j*bank (sov: szuveren, bank: banki felar, exogen palya), sulya sb_j: a hiteles cegek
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
@#if ACC == 1
// KKV: a BGG-felar (efpA) a hitelhez juto cegeke; a tipus atlagos felara a hitelhez jutok tokesulyaval (acc) mu-vel csokken,
// a tokesuly a BGG-felarra reagal (nincs onerosito hurok). A nagyvallalatnak nincs hozzaferesi margoja.
efpA_E = chi_E*(q_E + k_E - nw_E) + @{SBKE}(tsov_E + tdpr)*@{SOVT} + tbank_E*bank@{SBKC};
efpA_D = chi_D*(q_D + k_D - nw_D) + @{SBKD}(tsov_D + tdpr)*@{SOVT} + tbank_D*bank@{SBKC};
efp_E = efpA_E - mu_acc_E*acc_E;
efp_D = efpA_D - mu_acc_D*acc_D;
acc_E = rho_acc*acc_E(-1) - lambda_acc_E*efpA_E;
acc_D = rho_acc*acc_D(-1) - lambda_acc_D*efpA_D;
@#else
efp_E = chi_E*(q_E + k_E - nw_E) + @{SBKE}(tsov_E + tdpr)*@{SOVT} + tbank_E*bank@{SBKC};
efp_D = chi_D*(q_D + k_D - nw_D) + @{SBKD}(tsov_D + tdpr)*@{SOVT} + tbank_D*bank@{SBKC};
@#endif
efp_L = chi_L*(q_L + k_L - nw_L) + @{SBKL}(tsov_L + tdpr)*@{SOVT} + tbank_L*bank@{SBKC};
nw_E = omega_nw*(nw_E(-1) + lev_E*(ret_E - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_E - 1)*((tsov_E + tdpr)*@{SOVTL} + tbank_E*bank(-1))
       ;
nw_D = omega_nw*(nw_D(-1) + lev_D*(ret_D - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_D - 1)*((tsov_D + tdpr)*@{SOVTL} + tbank_D*bank(-1))
       ;
nw_L = omega_nw*(nw_L(-1) + lev_L*(ret_L - (r(-1) - infl)))
       + omega_nw*(r(-1) - infl)
       - gam_nwx*(lev_L - 1)*((tsov_L + tdpr)*@{SOVTL} + tbank_L*bank(-1))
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
@#if SZOCHO == 1
szw = sz_debt*tax_debt/wlc;
wf = w + szw;
wz_E = aa_E*wf + (1-aa_E)*@{PIM};
wz_D = aa_D*wf + (1-aa_D)*@{PIM};
wz_L = aa_L*wf + (1-aa_L)*@{PIM};
@#else
wz_E = aa_E*w + (1-aa_E)*@{PIM};
wz_D = aa_D*w + (1-aa_D)*@{PIM};
wz_L = aa_L*w + (1-aa_L)*@{PIM};
@#endif
mc_E = zeta_E*rk_E + (1-zeta_E)*wz_E - a;
mc_D = zeta_D*rk_D + (1-zeta_D)*wz_D - a;
mc_L = zeta_L*rk_L + (1-zeta_L)*wz_L - a;
y_E = (1-phi_E)*d_E + phi_E*@{YXE};
y_D = (1-phi_D)*d_D + phi_D*@{YXD};
y_L = (1-phi_L)*d_L + phi_L*@{YXL};
z_E = rho_kz*zeta_E*(rk_E - wz_E) + y_E - a;
z_D = rho_kz*zeta_D*(rk_D - wz_D) + y_D - a;
z_L = rho_kz*zeta_L*(rk_L - wz_L) + y_L - a;
@#if SZOCHO == 1
l_E = z_E - rho_z*(wf - wz_E);
l_D = z_D - rho_z*(wf - wz_D);
l_L = z_L - rho_z*(wf - wz_L);
@#else
l_E = z_E - rho_z*(w - wz_E);
l_D = z_D - rho_z*(w - wz_D);
l_L = z_L - rho_z*(w - wz_L);
@#endif
@{KBZ}k_E(-1) = z_E - rho_kz*(rk_E - wz_E);
@{KBZ}k_D(-1) = z_D - rho_kz*(rk_D - wz_D);
@{KBZ}k_L(-1) = z_L - rho_kz*(rk_L - wz_L);
ll = shl_E*l_E + shl_D*l_D + shl_L*l_L;
im = shm_E*(z_E - rho_z*(@{PIM} - wz_E))
   + shm_D*(z_D - rho_z*(@{PIM} - wz_D))
   + shm_L*(z_L - rho_z*(@{PIM} - wz_L));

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
       + lam_x/(1+beta*vth_x)*(mc_E - rer @{TCX} - pxf_E) @{MXS};
pxf_E = pxf_E(-1) + pixf_E;
pixf_D = beta/(1+beta*vth_x)*pixf_D(+1) + vth_x/(1+beta*vth_x)*pixf_D(-1)
       + lam_x/(1+beta*vth_x)*(mc_D - rer @{TCX} - pxf_D) @{MXS};
pxf_D = pxf_D(-1) + pixf_D;
pixf_L = beta/(1+beta*vth_x)*pixf_L(+1) + vth_x/(1+beta*vth_x)*pixf_L(-1)
       + lam_x/(1+beta*vth_x)*(mc_L - rer @{TCX} - pxf_L) @{MXS};
pxf_L = pxf_L(-1) + pixf_L;
piw  = beta/(1+beta*vth_w)*piw(+1) + vth_w/(1+beta*vth_w)*piw(-1)
       + lam_w/(1+beta*vth_w)*(@{SIGWT}/(1-habit)*(c - habit*c(-1))
                                + fii*ll - w) + e_w_ar;
w  = w(-1) + piw - infl;

// =====================================================================================================
// 5. KERESLET, KULKERESKEDELEM, KULSO MERLEG
// y_d: hazai vegso kereslet; d_j: a tipus hazai kereslete (CES a tipusok kozott, eps_ces; Armington-importverseny sf_j importaranyal,
// eta_m rugalmassaggal); mf: vegso import. A vegso kereslet nu_nf (0,304) hanyada nem vallalati termek (allam, oktatas,
// egeszsegugy, lakas), importmentes es aranyosan mozog: ezzel a tipusok hazai ertekesitese pontosan megegyezik a kiadasi oldal
// vallalati reszevel (v154c). x_j: exportkereslet (JV reszleges alkalmazkodas, hx; tipusonkenti rugalmassag mu_x_j).
// TRADE: az euro kereskedelmi csatornaja (1 = keresleteltolas, 2 = a kereskedes koltsegenek csokkenese); n_xD: uj KKV-exportorok;
// v_F, n_F: a kulfoldi termelok ugyanilyen elonye a hazai piacon. y: GDP a kiadasi oldalrol; bstar: kulso nettoposzicio.
// =====================================================================================================
y_d = shd_c*c + shd_i*@{IIB} + shd_g*g;
d_E = y_d + sf_E*eta_m*@{RERF} - eps_ces*p_E @{IMPTE};
d_D = y_d + sf_D*eta_m*@{RERF} - eps_ces*p_D @{IMPTD};
d_L = y_d + sf_L*eta_m*@{RERF} - eps_ces*p_L @{IMPTL};
mf = y_d - eta_m*(mw_E*(1-sf_E)+mw_D*(1-sf_D)+mw_L*(1-sf_L))*@{RERF} @{MFT};
@#if TRADE >= 1
v_F = hx*v_F(-1) + (1-hx)*tmf*@{UCR};
n_F = (1-dx_x)*n_F(-1) + dx_x*entry_f*@{UCR};
@#endif
x_E = hx*x_E(-1) - @{MUXE}*@{XPE} @{TRDXE} + e_x_ar
@#if XLT > 0
      + (1-hx)*xs_E
@#endif
      ;
@#if XLT > 0
xs_E = rho_s*xs_E(-1) - (1-rho_s)*(@{XLT}*@{MUXE}/mu_x - @{MUXE}/(1-hx))*@{XPE};
@#endif
x_D = hx*x_D(-1) - @{MUXD}*@{XPD} @{TRDXD} + e_x_ar
@#if XLT > 0
      + (1-hx)*xs_D
@#endif
      ;
@#if XLT > 0
xs_D = rho_s*xs_D(-1) - (1-rho_s)*(@{XLT}*@{MUXD}/mu_x - @{MUXD}/(1-hx))*@{XPD};
@#endif
x_L = hx*x_L(-1) - @{MUXL}*@{XPL} @{TRDXL} + e_x_ar
@#if XLT > 0
      + (1-hx)*xs_L
@#endif
      ;
@#if XLT > 0
xs_L = rho_s*xs_L(-1) - (1-rho_s)*(@{XLT}*@{MUXL}/mu_x - @{MUXL}/(1-hx))*@{XPL};
@#endif
xx = wx_E*x_E + wx_D*@{XDT} + wx_L*x_L;
@#if TRADE >= 1
n_xD = (1-dx_x)*n_xD(-1) + dx_x*entry_d*@{UCR};
xD_t = x_D + n_xD;
@#endif
px = wx_E*(@{XPE} + rer) + wx_D*(@{XPD} + rer) + wx_L*(@{XPL} + rer);
y  = sc*c + si*@{IIB} + sg*g + sx*xx - sm*(1-fsh)*im - sm*fsh*mf;
bstar = (1/beta)*bstar(-1) + sx*(px + xx) - (@{IMTAG}) - fpay;

// =====================================================================================================
// 6. FISKALIS BLOKK (kozos blokk, redukalt alak RF0; minden tetel a negyedeves GDP aranyaban)
// rs: uj kibocsatasu hozam (a forint- es a devizaadossag fxsh-sulyos atlaga; az euroval a felar kap_x resze es a forint-euro res
// nem inflacios resze eltunik); rgn: eloretekinto hozam; rgef: az allomany atlagkamata (fokozatos atarazodas); bg: adossag.
// tax_debt: celpalyas adossagszabaly (rho_T simitas, phi_b adossagkorrekcio); a kamatmegtakaritas egyosszegu adocsokkentesként
// kerul vissza (tls). fpay: a kulfoldiek kamatjovedelme a kulso merlegben. pb ... bgy_ratio: riportvaltozok, nem hajtanak semmit.
// =====================================================================================================
rev_disc = eps_revenue;
ftrans   = eps_ftrans;
@#if RF0 == 1
rs = r + kap_x*@{SOVT} - fxsh*(1-uni)*r - (1-fxsh)*eurm*(gap_hx - gap_inf);
rgn = (1-rho_n)*rs + rho_n*rgn(+1);
rgef = rho_m*rgef(-1) + (1-rho_m)*rgn;
intg = bbar_g/pg*rgef(-1);
bg = qbar*bg(-1) + intg + qbar*bbar_x*dep - qbar*bbar_g*infl
     + sg*g + ftrans - tls;
@#else
rsh = r + kap_x*@{SOVT} - eurm*(gap_hx - gap_inf);
rsx = kap_x*@{SOVT} + uni*r;
rgh = (1-rho_nh)*rsh + rho_nh*rgh(+1);
rgx = (1-rho_nx)*rsx + rho_nx*rgx(+1);
rgeh = rho_mh*rgeh(-1)  + (1-rho_mh)*rgh;
rgex = rho_mxg*rgex(-1) + (1-rho_mxg)*rgx;
inth = bbar_h/pg*rgeh(-1);
intx = bbar_x/pg*rgex(-1);
bg = qbar*bg(-1) + inth + intx + qbar*bbar_x*dep - qbar*bbar_g*infl
     + sg*g + ftrans - tls;
@#endif
gdp_price = sx*px - sm*@{RM};
tax_auto  = tax_ratio*tax_elasticity*(y + gdp_price);
  @#define BTL = "(bbar_g*(y(-1) + gdp_price(-1)) + debt_target(-1))"
@#if ADOSCEL != 0
  @#define BTL = "(" + BTL + " + tg_c*eurm(-1))"
@#endif
@#if RF0 == 1
tax_debt  = (1-tax_pause)*( rho_T*tax_debt(-1)
            + (1-rho_T)*(intg + qbar*bbar_x*dep - qbar*bbar_g*infl + sg*g + ftrans
                         + (qbar-1)*@{BTL} - tax_auto - rev_disc)
            + phi_b*(bg(-1) - @{BTL}) );
@#else
tax_debt  = (1-tax_pause)*( rho_T*tax_debt(-1)
            + (1-rho_T)*(inth + intx + qbar*bbar_x*dep - qbar*bbar_g*infl + sg*g + ftrans
                         + (qbar-1)*@{BTL} - tax_auto - rev_disc)
            + phi_b*(bg(-1) - @{BTL}) );
@#endif
tls       = tax_debt + tax_auto + rev_disc;
@#if RF0 == 1
fpay = spbar/pg*thbar*bg(-1) + theta_f*intg - theta_dep*dep;
pb     = tls - sg*g - ftrans;
intexp = intg + bg(-1)*(rgbar-1)/pg;
bal    = pb - intexp;
dbg    = bg - bg(-1);
gvt    = qbar*bbar_x*dep - qbar*bbar_g*infl + bg(-1)*(qbar-1-(rgbar-1)/pg);
gainf  = -theta_f*intg;
dtrf   = (1-theta_f)*intg;
fsav   = -intg;
@#else
fpay = spbar/pg*thbar*bg(-1) + theta_x*intx
       + theta_h*(inth - bbar_h/(beta*pg)*dep);
pb     = tls - sg*g - ftrans;
intexp = inth + intx + bg(-1)*(rgbar-1)/pg;
bal    = pb - intexp;
dbg    = bg - bg(-1);
gvt    = qbar*bbar_x*dep - qbar*bbar_g*infl + bg(-1)*(qbar-1-(rgbar-1)/pg);
gainf  = -(theta_h*inth + theta_x*intx);
dtrf   = (1-theta_h)*inth + (1-theta_x)*intx;
fsav   = -(inth + intx);
@#endif
bgy    = bg/4;
bgy_ratio = (bg - bbar_g*(y + gdp_price))/4;
@#if SOVG == 1
sovg = phi_sg*bgy_ratio(-1);
@#endif

// =====================================================================================================
// 7. MONETARIS REZSIM ES KULSO ZARAS (uni = 0 forint, uni = 1 euro)
// Forint: Taylor-szabaly (JV) es UIP adossagrugalmas felarral (nu_b). Euro: a hazai kamat = az EKB kamata (0) + a felar zsov_eu
// resze + adossagrugalmas felar (nu_uni); dep = 0. ZDEC=1: a zsov_eu sulya a belepes utan rho-val lecseng (zd).
// Rogzitett arfolyam a belepes elott (ufx = 1, uni = 0; v184: a Tanacs dontesetol): dep = 0, a hazai kamatot az UIP adja.
// =====================================================================================================
(1-ufx)*(r - gam_i*r(-1) - (1-gam_i)*phi_pi*infl @{TYG} - eps_r)
    + (ufx-uni)*(r @{RECB} - dep(+1) + nu_b*bstar - zsov_uip*@{SOVT} - e_pr_ar)
    + uni*(r @{RECB} - zsov_eu*@{ZDT}@{SOVT} + nu_uni*bstar) = 0;
(1-ufx)*(r @{RECB} - dep(+1) + nu_b*bstar - zsov_uip*@{SOVT} - e_pr_ar) + ufx*(dep - dconv) = 0;
rer = rer(-1) + dep - infl;
@#if IMPC == 1
// -DIMPC=1 (v159, nem JV): ragados importar. A kulfoldi exportor forintban araz (Calvo, xi_m, indexalas vth_m); a cel a kulfoldi
// koltseg forintban (rer). pmr: az importar a hazai arszinthez kepest; ez lep a rer helyere a koztes es a vegso import araban,
// az importversenyben, a kulso merlegben es a GDP-deflatorban. IMPC=0: teljes, azonnali athatas (JV).
pim_inf = beta/(1+beta*vth_m)*pim_inf(+1) + vth_m/(1+beta*vth_m)*pim_inf(-1)
          + lam_m/(1+beta*vth_m)*(rer - pmr);
pmr = pmr(-1) + pim_inf - infl;
@#endif
@#if ZDEC == 1
zd = (1-uni) + uni*@{RHOZ}*zd(-1);
@#endif

// =====================================================================================================
// 8. SOKKFOLYAMATOK (JV, AR(1)); a determinisztikus euro-futasban nullak
// =====================================================================================================
@#if TFPV != 0
// -DTFPV=x (v161, feltett forgatokonyv, nem modelleredmeny): a belepestol (eurm) x%-os tartos TFP-szint, 5 eves felezesi idovel
atf = 0.5^(1/20)*atf(-1) + (1-0.5^(1/20))*(@{TFPV}/100)*eurm;
a       = rho_a*a(-1) + eps_a + atf - rho_a*atf(-1);
@#else
a       = rho_a*a(-1) + eps_a;
@#endif
e_x_ar  = rho_x*e_x_ar(-1) + eps_x;
e_c_ar  = rho_c*e_c_ar(-1) + eps_c;
e_w_ar  = rho_w*e_w_ar(-1) + eps_w;
e_i_ar  = rho_i*e_i_ar(-1) + eps_i;
e_pr_ar = rho_pr*e_pr_ar(-1) + eps_pr;
e_mx_ar = rho_mx*e_mx_ar(-1) + eps_mx;
@#if STOCH == 1 && SOVSH == 1
sovs = rho_sv*sovs(-1) + eps_sov;
@#endif
@#if STOCH == 1 && ECBR == 1
recb = rho_e*recb(-1) + (1-rho_e)*phi_e*e_x_ar;
@#endif
@#if GVISSZA == 1
// -DGVISSZA=1 (v161): a kamatmegtakaritast az allam fogyasztasra kolti (sg*g = -intg), nem adja vissza adocsokkentesként
g       = -intg/sg + eps_g;
@#else
g       = rho_g*g(-1) + eps_g;
@#endif
end;

@#if STOCH == 1
initval;
@{ZD0}
@#if UNIV == 1
sov = -0.005; bank = -0.001125; uni = 1; ufx = 1;
@#else
sov = 0; bank = 0; uni = 0; ufx = 0;
@#endif
eurm = @{UNIV}; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
steady;
check;
shocks;
var eps_a;  stderr 0.02152;
var eps_x;  stderr 0.02464;
var eps_c;  stderr 0.00203;
var eps_md; stderr 0.00420;
var eps_mx; stderr @{SDMX};
var eps_w;  stderr 0.00932;
var eps_i;  stderr 0.01003;
var eps_q;  stderr 0.00393;
@#if KOZOS == 0
var eps_r;  stderr 0.00247;
var eps_pr; stderr 0.00666;
@#endif
var eps_g;  stderr @{SDG};
@#if SOVSH == 1 && UNIV == 1
var eps_sov; stderr @{SDSOV};
@#endif
end;
stoch_simul(order=1, irf=0, nograph, nofunctions, noprint, ar=0) y_E y_D y_L y c infl rer ll x_E x_L d_D r;
@#else
initval;
@{ZD0}
sov = 0; bank = 0; uni = 0; ufx = 0;
@#if CREDR >= 1 && TRADE >= 1
ucr = 0;
@#endif
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;

@#if SCENARIO == 1 && CRED == 1
endval;
@{ZD1}
sov = -0.005*@{P1}; bank = -0.001125*@{P1}; uni = @{UV1}; ufx = @{UV1};
@#if CREDR >= 1 && TRADE >= 1
ucr = @{P1};
@#endif
eurm = @{P1}; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
@#elseif SCENARIO == 1
endval;
@{ZD1}
sov = -0.005; bank = -0.001125; uni = 1; ufx = 1;
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
@#elseif SCENARIO == 2
endval;
@{ZD1}
sov = -0.00625; bank = -0.00175; uni = 1; ufx = 1;
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
@#elseif SCENARIO == 3
endval;
@{ZD1}
sov = -0.00375; bank = -0.0005; uni = 1; ufx = 1;
eurm = 1; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
@#else

endval;
@{ZD0}
sov = 0; bank = 0; uni = 0; ufx = 0;
eurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;
end;
@#endif

steady;

@#if SCENARIO == 1 && CRED == 1
shocks;
var uni; periods 1:12; values 0;
@#if UFXT > 1
var ufx; periods 1:@{UFXT-1}; values 0;
@#endif
@#if CREDR >= 1 && TRADE >= 1
var ucr; periods 1:12; values 0;
@#endif
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (@{P1}*(-0.00025)) (@{P1}*(-0.0005)) (@{P1}*(-0.00075)) (@{P1}*(-0.001)) (@{P1}*(-0.00125)) (@{P1}*(-0.0015)) (@{P1}*(-0.00175)) (@{P1}*(-0.002)) (@{P1}*(-0.00225)) (@{P1}*(-0.0025)) (@{P1}*(-0.00275)) (@{P1}*(-0.003)) (@{P1}*(-0.0035)) (@{P1}*(-0.004)) (@{P1}*(-0.0045)) (@{P1}*(-0.005));
var bank;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(0)) (@{P1}*(-0.00028125)) (@{P1}*(-0.0005625)) (@{P1}*(-0.00084375)) (@{P1}*(-0.001125));
var eurm; periods 1:12; values 0;
@#if CONVL == 1
var dconv; periods @{CONVT}; values (@{CONV});
@#endif
end;
shocks(learnt_in=3);
var uni; periods 3:12; values 0;
@#if UFXT > 3
var ufx; periods 3:@{UFXT-1}; values 0;
@#endif
@#if CREDR >= 1 && TRADE >= 1
var ucr; periods 3:12; values 0;
@#endif
var sov;
periods 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (@{P2}*(-0.00075)) (@{P2}*(-0.001)) (@{P2}*(-0.00125)) (@{P2}*(-0.0015)) (@{P2}*(-0.00175)) (@{P2}*(-0.002)) (@{P2}*(-0.00225)) (@{P2}*(-0.0025)) (@{P2}*(-0.00275)) (@{P2}*(-0.003)) (@{P2}*(-0.0035)) (@{P2}*(-0.004)) (@{P2}*(-0.0045)) (@{P2}*(-0.005));
var bank;
periods 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(0)) (@{P2}*(-0.00028125)) (@{P2}*(-0.0005625)) (@{P2}*(-0.00084375)) (@{P2}*(-0.001125));
var eurm; periods 3:12; values 0;
@#if CONVL == 3
var dconv; periods @{CONVT}; values (@{CONV});
@#endif
end;
endval(learnt_in=3);
sov = -0.005*@{P2}; bank = -0.001125*@{P2}; uni = @{UV2}; ufx = @{UV2}; eurm = @{P2};
@#if CREDR >= 1 && TRADE >= 1
ucr = @{P2};
@#endif
end;
shocks(learnt_in=11);
var uni; periods 11:12; values 0;
@#if UFXT > 11
var ufx; periods 11:@{UFXT-1}; values 0;
@#endif
@#if CREDR >= 1 && TRADE >= 1
var ucr; periods 11:12; values 0;
@#endif
var sov;
periods 11 12 13 14 15 16;
values (@{P3}*(-0.00275)) (@{P3}*(-0.003)) (@{P3}*(-0.0035)) (@{P3}*(-0.004)) (@{P3}*(-0.0045)) (@{P3}*(-0.005));
var bank;
periods 11 12 13 14 15 16;
values (@{P3}*(0)) (@{P3}*(0)) (@{P3}*(-0.00028125)) (@{P3}*(-0.0005625)) (@{P3}*(-0.00084375)) (@{P3}*(-0.001125));
var eurm; periods 11:12; values 0;
@#if CONVL == 11
var dconv; periods @{CONVT}; values (@{CONV});
@#endif
end;
endval(learnt_in=11);
sov = -0.005*@{P3}; bank = -0.001125*@{P3}; uni = @{UV3}; ufx = @{UV3}; eurm = @{P3};
@#if CREDR >= 1 && TRADE >= 1
ucr = @{P3};
@#endif
end;
shocks(learnt_in=13);
var sov;
periods 13 14 15 16;
values (1*(-0.0035)) (1*(-0.004)) (1*(-0.0045)) (1*(-0.005));
var bank;
periods 13 14 15 16;
values (1*(-0.00028125)) (1*(-0.0005625)) (1*(-0.00084375)) (1*(-0.001125));
@#if CONVL == 13
var dconv; periods @{CONVT}; values (@{CONV});
@#endif
end;
endval(learnt_in=13);
sov = -0.005*1; bank = -0.001125*1; uni = 1; ufx = 1; eurm = 1;
@#if CREDR >= 1 && TRADE >= 1
ucr = 1;
@#endif
end;
@#elseif SCENARIO == 1
shocks;
var uni;  periods 1:12; values 0;
@#if UFXT > 1
var ufx; periods 1:@{UFXT-1}; values 0;
@#endif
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
@#if UFXT > 1
var ufx; periods 1:@{UFXT-1}; values 0;
@#endif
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
@#if UFXT > 1
var ufx; periods 1:@{UFXT-1}; values 0;
@#endif
var sov;
periods 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16;
values -0.0001875 -0.000375 -0.0005625 -0.00075 -0.0009375 -0.001125
       -0.0013125 -0.0015 -0.0016875 -0.001875 -0.0020625 -0.00225
       -0.002625 -0.003 -0.003375 -0.00375;
var bank;
periods 1:12 13 14 15 16;
values 0 -0.000125 -0.00025 -0.000375 -0.0005;
end;
@#else
shocks;
var uni; periods 1:12; values 0;
@#if UFXT > 1
var ufx; periods 1:@{UFXT-1}; values 0;
@#endif
@#if CREDR >= 1 && TRADE >= 1
var ucr; periods 1:12; values 0;
@#endif
end;
@#endif
@#if SCENARIO <= 3 && CRED == 0

shocks;
var eurm; periods 1:12; values 0;
end;
@#endif

@#if VALSAG == 1

shocks(learnt_in=@{VTC});
var sov;
periods @{VTC+0} @{VTC+1} @{VTC+2} @{VTC+3} @{VTC+4} @{VTC+5} @{VTC+6} @{VTC+7} @{VTC+8} @{VTC+9} @{VTC+10} @{VTC+11} @{VTC+12} @{VTC+13} @{VTC+14} @{VTC+15} @{VTC+16} @{VTC+17} @{VTC+18} @{VTC+19} @{VTC+20} @{VTC+21} @{VTC+22} @{VTC+23} @{VTC+24} @{VTC+25} @{VTC+26} @{VTC+27};
values (@{VBASE} + @{VPEAK}*0.4/40000) (@{VBASE} + @{VPEAK}*0.4/40000) (@{VBASE} + @{VPEAK}*0.4/40000) (@{VBASE} + @{VPEAK}*0.4/40000) (@{VBASE} + @{VPEAK}*0.5/40000) (@{VBASE} + @{VPEAK}*0.5/40000) (@{VBASE} + @{VPEAK}*0.5/40000) (@{VBASE} + @{VPEAK}*0.5/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*1.0/40000) (@{VBASE} + @{VPEAK}*1.0/40000) (@{VBASE} + @{VPEAK}*1.0/40000) (@{VBASE} + @{VPEAK}*1.0/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.6/40000) (@{VBASE} + @{VPEAK}*0.3/40000) (@{VBASE} + @{VPEAK}*0.3/40000) (@{VBASE} + @{VPEAK}*0.3/40000) (@{VBASE} + @{VPEAK}*0.3/40000) (@{VBASE} + @{VPEAK}*0.1/40000) (@{VBASE} + @{VPEAK}*0.1/40000) (@{VBASE} + @{VPEAK}*0.1/40000) (@{VBASE} + @{VPEAK}*0.1/40000);
end;
@#endif
@#if CRED == 1 || VALSAG == 1
perfect_foresight_with_expectation_errors_setup(periods=@{HORIZON});
perfect_foresight_with_expectation_errors_solver;
@#else
perfect_foresight_setup(periods=@{HORIZON});
perfect_foresight_solver;
@#endif

@#endif


