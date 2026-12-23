function [T, E, Y] = kalib_futtat(specek, opc)
% KALIB_FUTTAT  Kalibracios valtozatok futtatasa a v184 munkapeldanyan: eredmenyek, BK-feltetel, ellenorzesek.
%
%   [T, E] = kalib_futtat(specek)            specek: struct tomb (lasd kalib_general), vagy egy oszlopnev
%   [T, E] = kalib_futtat('claude_2026_12_18', struct('blokkonkent', true))
%
% Opciok (opc mezoi):
%   blokkonkent  ha a specek egy oszlopnev: a teljes oszlop mellett csoportonkent kulon is fut (alap: true)
%   referencia   endo_simul matrix: ehhez meri a max. elterest (a v184-regressziohoz)
%   csendes      ne irjon a kepernyore (alap: false)
%
% T: soronkent egy valtozat. Ablakok (eltérés az euro nelkuli palyatol, %):
%   _35    a belepestol szamitott 3-5. ev ((t_bel+8)-(t_bel+19). negyedev; v184-en 21-32.)
%   _1620s Samu konvencioja: a 61-80. negyedev (a belepes utan a 13-17. ev; a v13 is ezt hasznalta)
%   _1620  a belepestol szamitott 16-20. ev ((t_bel+60)-(t_bel+79). negyedev; v184-en 73-92.)
%   _tart  a 400. negyedev
% BK: a terminalis lokális Blanchard-Kahn-feltetel harom rezsimben (forint, rogzitett arfolyam, euro).
% E: az osszes valtozat ellenorzesei (kalib_ellenoriz) egy tablaban.
if nargin < 2, opc = struct(); end
if ~isfield(opc, 'blokkonkent'), opc.blokkonkent = true; end
if ~isfield(opc, 'referencia'), opc.referencia = []; end
if ~isfield(opc, 'csendes'), opc.csendes = false; end
itt = fileparts(mfilename('fullpath'));
addpath(itt);                       % a gen/<valtozat>/ mappabol futva is lassa a kalib_* fuggvenyeket
P = kalib_tabla();
if ischar(specek) || isstring(specek)
    specek = kalib_valtozatok(string(specek), P, opc.blokkonkent);
end
dyn = '/Applications/Dynare/6.5-arm64/matlab';
if isempty(which('dynare')) && isfolder(dyn), addpath(dyn); end
vissza = pwd; takarit = onCleanup(@() cd(vissza));
valt = {'y_E', 'E'; 'y_D', 'D'; 'y_L', 'L'; 'y', 'GDP'; 'c', 'C'};
global M_ oo_ options_ %#ok<GVMIS>
T = table(); E = table(); Y = {};
for s = 1:numel(specek)
    sp = specek(s);
    g = kalib_general(sp, P);
    cd(g.dir);
    sor = table(string(sp.nev), string(leiras_(sp)), strjoin(g.elter, ' '), 'VariableNames', {'valtozat', 'leiras', 'elter'});
    sor.status = NaN;
    for v = 1:size(valt, 1)
        for a = {'35', '1620s', '1620', 'tart'}, sor.([valt{v, 2} '_' a{1}]) = NaN; end
    end
    for f = {'bk_forint', 'bk_fix', 'bk_euro', 'n_instabil', 'n_elore', 'max_elteres', 'n_hiba', 'n_figy'}, sor.(f{1}) = NaN; end
    try
        evalc(['dynare ' g.mod ' noclearall nolog']);
        st = oo_.deterministic_simulation.status;
        Ys = oo_.endo_simul; Y{s} = Ys; %#ok<AGROW>
        tb = g.ertek.t_bel;
        ab = {'35', tb+8, tb+19; '1620s', 61, 80; '1620', tb+60, tb+79};
        sor.status = double(st);
        for v = 1:size(valt, 1)
            x = 100*Ys(strcmp(M_.endo_names, valt{v, 1}), 2:end);
            for a = 1:size(ab, 1)
                sor.([valt{v, 2} '_' ab{a, 1}]) = mean(x(ab{a, 2}:ab{a, 3}));
            end
            sor.([valt{v, 2} '_tart']) = x(end);
        end
        [sor.bk_forint, sor.bk_fix, sor.bk_euro, sor.n_instabil, sor.n_elore] = bk_(M_, oo_, options_);
        if ~isempty(opc.referencia)
            sor.max_elteres = max(abs(Ys(:) - opc.referencia(:)));
        else
            sor.max_elteres = NaN;
        end
        Ek = kalib_ellenoriz(cellstr(M_.param_names), M_.params, g, P);
        sor.n_hiba = sum(Ek.statusz == "HIBA"); sor.n_figy = sum(Ek.statusz == "FIGY");
        Ek = addvars(Ek, repmat(string(sp.nev), height(Ek), 1), 'Before', 1, 'NewVariableNames', 'valtozat');
        E = [E; Ek]; %#ok<AGROW>
    catch hiba
        sor.status = -1;
        warning('kalib_futtat: %s nem futott le: %s', sp.nev, hiba.message);
    end
    T = [T; sor]; %#ok<AGROW>
    if ~opc.csendes
        fprintf('%-34s E %5.2f/%5.2f  D %5.2f/%5.2f  L %5.2f/%5.2f  GDP %5.2f/%5.2f  BK %d%d%d  hiba %d figy %d\n', sp.nev, ...
            sor.E_35, sor.E_1620s, sor.D_35, sor.D_1620s, sor.L_35, sor.L_1620s, sor.GDP_35, sor.GDP_1620s, ...
            sor.bk_forint, sor.bk_fix, sor.bk_euro, sor.n_hiba, sor.n_figy);
    end
end
end

% =====================================================================================================
function s = leiras_(sp)
if isfield(sp, 'leiras') && ~isempty(sp.leiras), s = sp.leiras; else, s = sp.nev; end
end

function [bf, bx, be, ni, ne] = bk_(M_, oo_, options_)
% A modell linearis, de a rezsimvaltok (uni, ufx) szorzatkent lepnek be, ezert a Jacobi-matrix rezsimenkent mas.
opts = options_; opts.noprint = 1; opts.qz_criterium = 1 + 1e-6;
iu = strcmp(M_.exo_names, 'uni'); ix = strcmp(M_.exo_names, 'ufx');
rez = [0 0; 0 1; 1 1];   % forint, rogzitett arfolyam, euro
ok = zeros(1, 3); ni = NaN;
for r = 1:3
    oo1 = oo_;
    oo1.exo_steady_state = zeros(M_.exo_nbr, 1);
    oo1.exo_steady_state(iu) = rez(r, 1); oo1.exo_steady_state(ix) = rez(r, 2);
    try
        evalc('oo1.steady_state = evaluate_steady_state(zeros(M_.endo_nbr, 1), [oo1.exo_steady_state; oo1.exo_det_steady_state], M_, opts, true);');
        evalc('[ev, res] = check(M_, opts, oo1);');
        ok(r) = res;
        if r == 3, ni = sum(abs(ev) > 1 + 1e-6); end
    catch
        ok(r) = 0;
    end
end
bf = ok(1); bx = ok(2); be = ok(3); ne = M_.nsfwrd;
end
