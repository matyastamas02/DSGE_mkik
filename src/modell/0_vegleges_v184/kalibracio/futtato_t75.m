% futtato_t75.m -- a v184 kalibracios kornyezetenek szabvanyfutasa
% =====================================================================================================
% 1. Regresszio: Samu eredeti jv_dsge_kozponti.mod-ja (masolatban, a gen/ alatt) es a munkapeldany a v184 oszloppal.
%    Elvaras: a ket palya-matrix 1e-10-en belul azonos, es visszaadja Samu kozponti_palyak.csv-jet.
% 2. A parameterek.csv minden kitoltott javaslat-oszlopa: a teljes oszlop es csoportonkent kulon.
% Kimenet: output/tables/t75_kalib_v184.csv (eredmenyek), t75b_kalib_ellenorzes.csv (ellenorzesek).
% Futtatas:  matlab -batch "cd('src/modell/0_vegleges_v184/kalibracio'); futtato_t75"
% Ido: valtozatonkent kb. 10-20 s.
itt = fileparts(mfilename('fullpath'));
repo = itt; while ~isfile(fullfile(repo, 'CLAUDE.md')), repo = fileparts(repo); end
dyn = '/Applications/Dynare/6.5-arm64/matlab';
if isempty(which('dynare')) && isfolder(dyn), addpath(dyn); end
global M_ oo_ %#ok<GVMIS>

% --- 1a. az eredeti fajl futasa (masolatban; az eredeti/ mappaban semmi nem keletkezik) ---------------------
ged = fullfile(itt, 'gen', 'eredeti_v184');
if ~isfolder(ged), mkdir(ged); end
copyfile(fullfile(itt, '..', 'eredeti', 'jv_dsge_kozponti.mod'), fullfile(ged, 'e_v184.mod'));
fileattrib(fullfile(ged, 'e_v184.mod'), '+w');
cd(ged); evalc('dynare e_v184 noclearall nolog'); cd(itt);
Yref = oo_.endo_simul;
nevek_ref = cellstr(M_.endo_names);
% Samu kozponti_palyak.csv-je: a 'negyedev 0' sor a szimulacio 1. negyedeve; szazalek, a kamat (r) evesitve
Ks = readtable(fullfile(itt, '..', 'eredeti', 'ellenorzes', 'kozponti_palyak.csv'));
oszl = setdiff(Ks.Properties.VariableNames, {'negyedev'}, 'stable');
d = 0;
for v = oszl
    x = (100 + 300*strcmp(v{1}, 'r'))*Yref(strcmp(nevek_ref, v{1}), 2:end);
    n = min(height(Ks), numel(x));
    d = max(d, max(abs(x(1:n)' - Ks.(v{1})(1:n))));
end
fprintf('eredeti v184 vs Samu kozponti_palyak.csv: max elteres %.2e (szazalekpont)\n', d);

% --- 1b. a munkapeldany a v184 oszloppal --------------------------------------------------------------------
P = kalib_tabla();
spec = struct('nev', 'v184', 'oszlop', 'v184', 'csoportok', [], 'kodok', [], 'felulir', {cell(0, 2)}, ...
    'leiras', 'v184 (Samu), a munkapeldanyon');
[T, E] = kalib_futtat(spec, struct('referencia', Yref));
T.max_elteres_samu_csv(:) = NaN; T.max_elteres_samu_csv(1) = d;

% --- 2. a javaslat-oszlopok ------------------------------------------------------------------------------
fix = ["kod" "tipus" "csoport" "nev" "v184" "elfogadott" "megjegyzes"];
jav = setdiff(string(P.Properties.VariableNames), fix, 'stable');
jav(end+1) = "elfogadott";
for o = jav
    if all(P.(o) == ""), continue; end
    [T2, E2] = kalib_futtat(char(o), struct('blokkonkent', true));
    T2.max_elteres_samu_csv(:) = NaN;
    T = [T; T2]; E = [E; E2]; %#ok<AGROW>
end

writetable(T, fullfile(repo, 'output', 'tables', 't75_kalib_v184.csv'));
writetable(E, fullfile(repo, 'output', 'tables', 't75b_kalib_ellenorzes.csv'));
fprintf('\nt75: %d valtozat; a v184 munkapeldany max. elterese az eredetitol %.2e\n', height(T), T.max_elteres(1));
