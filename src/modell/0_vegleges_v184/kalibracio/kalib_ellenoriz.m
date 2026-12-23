function E = kalib_ellenoriz(pn, pv, g, P)
% KALIB_ELLENORIZ  Jozansagi ellenorzesek egy kalibracios valtozatra (a Dynare-futas parameterein).
%   pn, pv: a parameternevek (M_.param_names) es -ertekek (M_.params) a futas utan, vagyis MAR a szarmaztatott ertekekkel;
%   g: a kalib_general kimenete (g.ertek: a nyers ertekek, a forgatokonyvet is beleertve); P: a parameterek.csv.
% Kimenet: tabla (ellenorzes, ertek, statusz, leiras). Statusz: OK | HIBA (a kalibracio onellentmondo) | FIGY (dontes kell).
p = @(n) pv(strcmp(pn, n));
e = g.ertek;
v184 = @(k) kalib_ertek(P.v184(P.kod == k));
sor = {};
    function add(nev, x, jo, leiras, csakfigy)
        if nargin < 5, csakfigy = false; end
        if jo, st = "OK"; elseif csakfigy, st = "FIGY"; else, st = "HIBA"; end
        sor(end+1, :) = {string(nev), x, st, string(leiras)};
    end

for j = 'EDL'
    nwb = p(['nwb_' j]);
    add(['nwb_' j], nwb, nwb > 0 && nwb < 1, 'a hiteles cegek nettovagyon-aranya lev*sb-(lev-1) 0 es 1 koze esik');
    add(['lev_' j], p(['lev_' j]), p(['lev_' j]) >= 1, 'a kamatozo adossagra vetitett tokeattetel legalabb 1');
    add(['sb_' j], p(['sb_' j]), p(['sb_' j]) >= 0 && p(['sb_' j]) <= 1, 'a hiteles cegek tokearanya 0 es 1 kozott');
    add(['zeta_' j '_skalazott'], p(['zeta_' j]), p(['zeta_' j]) > 0 && p(['zeta_' j]) < 1, 'a skalazott tokehanyad 0 es 1 kozott');
    add(['aa_' j '_skalazott'], p(['aa_' j]), p(['aa_' j]) > 0 && p(['aa_' j]) < 1, 'a skalazott munkasuly a kompozitban 0 es 1 kozott');
end
s = p('om_E') + p('om_D') + p('om_L');
add('om_osszeg', s, abs(s - 1) < 1e-3, 'a kibocsatasi sulyok osszege 1');
s = p('shl_E') + p('shl_D') + p('shl_L');
add('shl_osszeg', s, abs(s - 1) < 1e-3, 'a foglalkoztatasi sulyok osszege 1');
s = p('sc') + p('si') + p('sg') + p('sx') - p('sm');
add('gdp_azonossag', s, abs(s - 1) < 2e-3, 'sc + si + sg + sx - sm = 1 (egy ablakbol kell venni oket)');
add('ka_ss', p('ka_ss'), p('ka_ss') > 0, 'a munkahanyad skalazo tenyezoje pozitiv (a koztes import kifer)');
nunf = p('nu_nf');
add('nu_nf', nunf, nunf >= 0.26 && nunf <= 0.33, 'a vegso kereslet nem vallalati, importmentes resze az ICIO-savban (0,26-0,33)', true);
add('gap_inf_le_gap_hx', p('gap_inf'), p('gap_inf') <= p('gap_hx'), 'a hozamkulonbseg inflacios resze nem nagyobb a teljes hozamkulonbsegnel');
x = (1 - p('kap_x')) * abs(e.sov16);
add('gap_hx_keplet', p('gap_hx') - x, abs(p('gap_hx') - x) < 5e-5, 'gap_hx = (1 - kap_x)*|sov16| (ha a kap_x vagy a sov16 valtozik, ezt is kell)', true);
x = e.sov12 / e.sov16;
add('sov12_per_sov16', x, abs(x - 0.6) < 0.01, 'a belepes elotti szukules a teljes 60%-a (a belepok mediánja)', true);
add('felar_osszes_bp', 1e4*4*abs(e.sov16)*(p('tsov_E') + p('tdpr')), true, 'a hiteles cegek felaranak tartos csokkenese, eves bp (tajekoztato)');
% fiskalis: az RF0-illesztes (rho_n, rho_m, theta_f) a v184 adossag-, deviza-, kamat- es inflacios adataihoz keszult
alap = ["bbar_g" "fxsh" "rgbar" "pibar"]; rf0 = ["rho_n" "rho_m" "theta_f"];
valt = alap(arrayfun(@(k) e.(k) ~= v184(k), alap));
rf0v = any(arrayfun(@(k) e.(k) ~= v184(k), rf0));
if isempty(valt) || rf0v
    l = "az RF0-parameterek (rho_n, rho_m, theta_f) a hasznalt adossag-, deviza-, kamat- es inflacios adatokhoz tartoznak";
else
    l = "valtozott: " + strjoin(valt, ', ') + ", de az RF0-parameterek a v184-ei -> az RF0-illesztest ujra kell futtatni";
end
add('rf0_illesztes', numel(valt), isempty(valt) || rf0v, l, true);
% berek: a xi_w a JV-becslesbol jon, amely fii = 8 mellett keszult; a gorbe meredeksege ehhez kepest
lamJV = (1 - 0.657)*(1 - p('beta')*0.657)/(0.657*(1 + 3*8));
add('lam_w_per_JV', p('lam_w')/lamJV, abs(p('lam_w')/lamJV - 1) < 0.2, ...
    'a berek Phillips-gorbejenek meredeksege a JV-becsles 20%-an belul (xi_w es fii egyutt)', true);
E = cell2table(sor, 'VariableNames', {'ellenorzes', 'ertek', 'statusz', 'leiras'});
end
