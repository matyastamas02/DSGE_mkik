% kalib_chi_bgg.m -- a felar tokeattetel-rugalmassaga (chi_j) a BGG-szerzodesbol
% =====================================================================
% A 2026-11-16-i Fable-valasz M1 pontja. A BGG (1999) szerzodes adott
% csodkoltseg (mu), allandosult tokeattetel (lev = Q*K/N) es allandosult
% felar (s = R^k/R) mellett meghatarozza a sigma-t es az omega_bar-t; ebbol
%     chi = d ln s / d ln lev     (omega_bar menten, sigma rogzitett)
% Ez a modell efpA_j = chi_j*(q_j + k_j - nw_j) + ... egyenletenek egyutthatoja.
%
% A szerzodes (ln omega ~ N(-sigma^2/2, sigma^2)):
%   z = (ln wb + sigma^2/2)/sigma,  F = Phi(z),  G = Phi(z - sigma)
%   Gam = wb*(1-F) + G,  Gam' = 1-F,  G' = wb*phi(z)/(wb*sigma) = phi(z)/sigma
%   lam = Gam'/(Gam' - mu*G')
%   s   = lam/(1 - Gam + lam*(Gam - mu*G))
%   lev = 1 + lam*(Gam - mu*G)/(1 - Gam)
%
% Ellenorzes (K1): BGG-alapertek (lev 2, eves felar 2%, mu 0.12) mellett
% chi kb. 0.04-0.05 (BGG 1999: 0.05; Fable: 0.041, sigma 0.271, eves csodrata 3%).
%
% Melyik tokeattetel: az SBAR logikaja szerint az adossag a hiteles cegeknel
% van, ezert a szerzodes az o tokeattetelukre vonatkozik:
%     lev_c = 1 + (lev - 1)/n_c,   n_c = a hiteles cegek sajattoke-aranya.
% Amig az Opten-meres nincs meg, n_c = sbar_j (a hiteles cegek tokearanya)
% kozelites (Fable). A meres utan a MERT_* sorokat kell kitolteni.
%
% Kimenet: output/tables/t74_chi_bgg.csv
% Futtatas: matlab -batch "cd('<repo>/src/modell/felreteve_M1_M2'); kalib_chi_bgg"

itt = fileparts(mfilename('fullpath'));
repo = fileparts(fileparts(fileparts(itt)));     % src/modell/felreteve_M1_M2 -> repo
tab = fullfile(repo, 'output', 'tables');

mu = 0.12; tipnev = 'EDL';
% a v13 alapjanak tokeattetele (LEVKAM: kamatozo adossag) es a hiteles cegek tokearanya (SBAR)
lev_kalib = [1.8531 1.7389 2.2486];          % KALIB (Opten, Tomi 50%)
nwk       = [0.3691 0.3937 0.3297];          % LEVKAM: a kamatozo resz (LVE/LVD/LVL)
sbar      = [0.60 0.40 0.47];                % SBAR (Opten)
lev_kam   = 1 + (lev_kalib - 1).*nwk;        % 1.315 / 1.291 / 1.412
lev_c     = 1 + (lev_kam - 1)./sbar;         % 1.525 / 1.728 / 1.876

esetek = {
    'BGG_ellenorzes',        [2 2 2],      0.02
    'regi_lev_felar2',       lev_kalib,    0.02
    'regi_lev_felar3',       lev_kalib,    0.03
    'levkam_felar2',         lev_kam,      0.02
    'levkam_felar3',         lev_kam,      0.03
    'hiteles_cegek_felar2',  lev_c,        0.02
    'hiteles_cegek_felar3',  lev_c,        0.03
    };

T = table();
for i = 1:size(esetek, 1)
    lv = esetek{i, 2}; sev = esetek{i, 3};
    s_q = (1 + sev)^(1/4);                   % negyedeves brutto felar
    for j = 1:3
        [ch, sg, wb, fq] = chi_(lv(j), s_q, mu);
        T = [T; table(string(esetek{i, 1}), string(tipnev(j)), lv(j), sev, mu, sg, wb, ...
            1 - (1 - fq)^4, ch, 'VariableNames', {'eset', 'tipus', 'lev', 'felar_eves', 'mu', ...
            'sigma', 'omega_bar', 'csodrata_eves', 'chi'})]; %#ok<AGROW>
    end
end
writetable(T, fullfile(tab, 't74_chi_bgg.csv'));
disp(T);

k1 = T.chi(T.eset == "BGG_ellenorzes");
fprintf('K1 BGG-ellenorzes: chi = %.4f (vart 0.04-0.05)\n', k1(1));
hc = T.chi(T.eset == "hiteles_cegek_felar2");
fprintf('Kozponti (hiteles cegek, 2%%): chi E %.4f D %.4f L %.4f\n', hc);
assert(k1(1) > 0.035 && k1(1) < 0.055, 'A BGG-ellenorzes nem teljesult.');

% =====================================================================
function [ch, sg, wb, F] = chi_(lev, s, mu)
% sigma es omega_bar a (lev, s) celertekhez; chi = d ln s / d ln lev numerikusan.
cel = @(x) [lev_(x(1), x(2), mu) - lev; s_(x(1), x(2), mu) - s];
x = [0.3; 0.5];
% alapMATLAB (nincs Optimization Toolbox): fminsearch a negyzetes maradekon, log-parameterekben
opt = optimset('Display', 'off', 'TolX', 1e-14, 'TolFun', 1e-24, 'MaxFunEvals', 2e4, 'MaxIter', 2e4);
cel2 = @(y) sum((cel([exp(y(1)); exp(y(2))])./[lev; s]).^2);
y = fminsearch(cel2, log(x), opt);
y = fminsearch(cel2, y, opt);
assert(cel2(y) < 1e-18, 'A szerzodes nem oldhato meg (lev %.3f, s %.5f): maradek %.2g.', lev, s, cel2(y));
sg = exp(y(1)); wb = exp(y(2));
h = 1e-6*wb;
ds = log(s_(sg, wb + h, mu)) - log(s_(sg, wb - h, mu));
dl = log(lev_(sg, wb + h, mu)) - log(lev_(sg, wb - h, mu));
ch = ds/dl;
F = Phi_((log(wb) + sg^2/2)/sg);
end

function [Gam, G, Gp, Gpp] = szerz_(sg, wb, mu) %#ok<INUSD>
z = (log(wb) + sg^2/2)/sg;
F = Phi_(z); G = Phi_(z - sg);
Gam = wb*(1 - F) + G; Gp = 1 - F; Gpp = exp(-z^2/2)/sqrt(2*pi)/sg;   % G'(wb) = wb*f(wb) = phi(z)/sg
end

function v = s_(sg, wb, mu)
[Gam, G, Gp, Gpp] = szerz_(sg, wb, mu);
lam = Gp/(Gp - mu*Gpp);
v = lam/(1 - Gam + lam*(Gam - mu*G));
end

function v = lev_(sg, wb, mu)
[Gam, G, Gp, Gpp] = szerz_(sg, wb, mu);
lam = Gp/(Gp - mu*Gpp);
v = 1 + lam*(Gam - mu*G)/(1 - Gam);
end

function p = Phi_(z)
p = 0.5*erfc(-z/sqrt(2));
end
