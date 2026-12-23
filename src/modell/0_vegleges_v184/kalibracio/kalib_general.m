function g = kalib_general(spec, P)
% KALIB_GENERAL  Egy kalibracios valtozat futtathato mappajanak eloallitasa a parameterek.csv-bol.
%
%   g = kalib_general(spec)        spec mezoi:
%       nev        a valtozat neve (betu, szam, _), ebbol lesz a gen/<nev>/ mappa es a k_<nev>.mod
%       oszlop     melyik javaslat-oszlop ertekeit vegye (alap 'v184'); ures cella -> v184
%       csoportok  string tomb: csak ezekben a csoportokban vegye az oszlopot (alap: mind)
%       kodok      string tomb: csak ezeknel a kodoknal vegye az oszlopot (alap: mind)
%       felulir    N x 2 cella {kod, ertek}: kozvetlen felulirasok (a legvegen)
%
% Kimenet: g.dir, g.mod, g.ertek (struct: kod -> szam), g.forras (struct: kod -> honnan jott), g.elter (kodok, ahol nem v184).
% A mappa tartalma: k_<nev>.mod (a jv_dsge_kalib.mod masolata), parameterek.inc, forgatokonyv.inc.
% A jv_dsge_kalib.mod-ot es az eredeti/ fajljait nem modositja.
if nargin < 2 || isempty(P), P = kalib_tabla(); end
spec = alap_(spec);
itt = fileparts(mfilename('fullpath'));
assert(~isempty(regexp(spec.nev, '^[A-Za-z][A-Za-z0-9_]*$', 'once')), 'kalib_general: rossz valtozatnev: %s', spec.nev);
oszl = string(spec.oszlop);
assert(ismember(oszl, string(P.Properties.VariableNames)), 'kalib_general: nincs ilyen oszlop: %s', oszl);

kif = P.v184; forras = repmat("v184", height(P), 1);
if oszl ~= "v184"
    hat = P.(oszl) ~= "";
    if ~isempty(spec.csoportok), hat = hat & ismember(P.csoport, string(spec.csoportok)); end
    if ~isempty(spec.kodok), hat = hat & ismember(P.kod, string(spec.kodok)); end
    kif(hat) = P.(oszl)(hat); forras(hat) = oszl;
end
for i = 1:size(spec.felulir, 1)
    k = find(P.kod == string(spec.felulir{i, 1}));
    assert(~isempty(k), 'kalib_general: ismeretlen kod a felulirasban: %s', spec.felulir{i, 1});
    x = spec.felulir{i, 2};
    if isnumeric(x), x = sprintf('%.17g', x); end
    kif(k) = string(x); forras(k) = "felulir";
end
g.ertek = struct(); g.forras = struct();
for i = 1:height(P)
    g.ertek.(P.kod(i)) = kalib_ertek(kif(i));
    g.forras.(P.kod(i)) = forras(i);
end
g.elter = P.kod(arrayfun(@(i) g.ertek.(P.kod(i)) ~= kalib_ertek(P.v184(i)), (1:height(P))'));

g.dir = fullfile(itt, 'gen', spec.nev);
if ~isfolder(g.dir), mkdir(g.dir); end
g.mod = ['k_' spec.nev];
copyfile(fullfile(itt, 'jv_dsge_kalib.mod'), fullfile(g.dir, [g.mod '.mod']));
fileattrib(fullfile(g.dir, [g.mod '.mod']), '+w');

% --- parameterek.inc --------------------------------------------------------------------------------
f = fopen(fullfile(g.dir, 'parameterek.inc'), 'w', 'n', 'UTF-8');
fprintf(f, '// GENERALT FAJL (kalib_general.m, %s) -- valtozat: %s, oszlop: %s. Kezzel ne ird.\n', ...
    string(datetime('now', 'Format', 'yyyy-MM-dd HH:mm')), spec.nev, oszl);
for i = find(P.tipus ~= "forgatokonyv")'
    fprintf(f, '%s = %s;   // %s\n', P.kod(i), kif(i), forras(i));
end
fclose(f);

% --- forgatokonyv.inc -------------------------------------------------------------------------------
e = g.ertek;
assert(e.t_bej == 1, 'kalib_general: a bejelentes negyedeve normalizalas, 1-nek kell lennie');
assert(all(mod([e.t_erm e.t_tan e.t_bel], 1) == 0) && 1 < e.t_erm && e.t_erm < e.t_tan && e.t_tan < e.t_bel, ...
    'kalib_general: az idozites 1 < t_erm < t_tan < t_bel egeszek kell legyen');
assert(e.hiteles > 0 && e.hiteles <= 1, 'kalib_general: a hitelesseg (0,1] koze esik');
iras_forgatokonyv_(fullfile(g.dir, 'forgatokonyv.inc'), e.sov12, e.sov16, e.hiteles, e.t_erm, e.t_tan, e.t_bel);
end

% =====================================================================================================
function s = alap_(s)
if ~isfield(s, 'oszlop') || isempty(s.oszlop), s.oszlop = 'v184'; end
if ~isfield(s, 'csoportok'), s.csoportok = []; end
if ~isfield(s, 'kodok'), s.kodok = []; end
if ~isfield(s, 'felulir'), s.felulir = cell(0, 2); end
end

function iras_forgatokonyv_(fajl, sov12, sov16, h, te, tt, tb)
% Az eredeti v184 forgatokonyvenek altalanositasa. A szuveren felar a bejelenteskor indul, a belepes elotti
% negyedevre (tb-1) linearisan eri el a sov12-t, majd a belepes utani negyedik negyedevre (tb+3) a sov16-ot.
% A vart palya a bejelenteskor es az ERM II-ben a teljes palya h-szorosa, a Tanacs dontesetol teljes.
% Az arfolyam a Tanacs dontesetol rogzitett (ufx), az eurotagsag (uni) es a kereskedelmi csatorna (ucr) a belepestol el.
ts = tb + 3;
ut = @(t) (t <= tb-1) .* (sov12 * t / (tb-1)) + (t > tb-1) .* (sov12 + (t - (tb-1)) / 4 * (sov16 - sov12));
f = fopen(fajl, 'w', 'n', 'UTF-8');
fprintf(f, '// GENERALT FAJL (kalib_general.m). sov12 = %.6g, sov16 = %.6g, hitelesseg = %.4g; ERM II %d., Tanacs %d., belepes %d. negyedev.\n', ...
    sov12, sov16, h, te, tt, tb);
fprintf(f, 'initval;\nzd = 1;\nsov = 0; uni = 0; ufx = 0;\nucr = 0;\neurm = 0; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;\nend;\n');
fprintf(f, 'endval;\nzd = 0;\nsov = %s; uni = 1; ufx = 1;\nucr = %s;\neurm = %s; tax_pause = 0; eps_revenue = 0; eps_ftrans = 0; debt_target = 0;\nend;\nsteady;\n', ...
    sz_(sov16*h), sz_(h), sz_(h));
blokk_(f, 1, '', h, tb, tt, ts, ut, true);
blokk_(f, te, sprintf('(learnt_in=%d)', te), h, tb, tt, ts, ut, true);
fprintf(f, 'endval(learnt_in=%d);\nsov = %s; uni = 1; ufx = 1; eurm = %s;\nucr = %s;\nend;\n', te, sz_(sov16*h), sz_(h), sz_(h));
blokk_(f, tt, sprintf('(learnt_in=%d)', tt), 1, tb, tt, ts, ut, true);
fprintf(f, 'endval(learnt_in=%d);\nsov = %s; uni = 1; ufx = 1; eurm = 1;\nucr = 1;\nend;\n', tt, sz_(sov16));
blokk_(f, tb, sprintf('(learnt_in=%d)', tb), 1, tb, tt, ts, ut, false);
fprintf(f, 'endval(learnt_in=%d);\nsov = %s; uni = 1; ufx = 1; eurm = 1;\nucr = 1;\nend;\n', tb, sz_(sov16));
fclose(f);
end

function blokk_(f, t0, fej, h, tb, tt, ts, ut, rezsim)
fprintf(f, 'shocks%s;\n', fej);
if rezsim && t0 <= tb-1, fprintf(f, 'var uni; periods %d:%d; values 0;\n', t0, tb-1); end
if rezsim && t0 <= tt-1, fprintf(f, 'var ufx; periods %d:%d; values 0;\n', t0, tt-1); end
if rezsim && t0 <= tb-1, fprintf(f, 'var ucr; periods %d:%d; values 0;\n', t0, tb-1); end
t = t0:ts;
fprintf(f, 'var sov;\nperiods %s;\nvalues %s;\n', strjoin(string(t), ' '), strjoin(arrayfun(@(x) "(" + sz_(h*ut(x)) + ")", t), ' '));
if rezsim && t0 <= tb-1, fprintf(f, 'var eurm; periods %d:%d; values 0;\n', t0, tb-1); end
fprintf(f, 'end;\n');
end

function s = sz_(x)
s = string(sprintf('%.17g', x));
end
