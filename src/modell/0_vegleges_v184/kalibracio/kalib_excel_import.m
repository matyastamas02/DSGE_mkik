function naplo = kalib_excel_import(xlsx, oszlopok)
% KALIB_EXCEL_IMPORT  A csapat kozos parameter-Excel-jebol a javaslat-oszlopok atvezetese a parameterek.csv-be.
%
%   kalib_excel_import('.../DSGE_dec_18_parameterezes.xlsx')
%   kalib_excel_import(xlsx, {'Claude','claude_2026_12_18'; 'Tomi','tomi'; 'Samu','samu'; 'Evelin','evelin'})
%
% Az Excel "Szabad paraméterek" lapjat olvassa (A: Név, C: Kódnév a modellfájlban, utana a szemelyek oszlopai).
% A sorokat a kodnev alapjan parositja; ahol az Excel szerint "nincs külön neve", ott a Név alapjan (lasd lent).
% Ha a javasolt ertek a v184-ertek kerekitese ugyanannyi tizedesre, ahany tizedese a javaslatnak van
% (pl. 0,118 a 0,1183 helyett), a cella URES marad (= "a v184 marad"): ez a kerekitett atvetelt valasztja el a valodi
% javaslattol (a 1,0074 a 1,006192 helyett javaslat). A kihagyott ertekeket a naplo listazza.
% Az Excel-t NEM commitoljuk (csapat-munkaanyag); a repoban a parameterek.csv az egyetlen forras.
if nargin < 2 || isempty(oszlopok)
    oszlopok = {'Claude', 'claude_2026_12_18'; 'Tomi', 'tomi'; 'Samu', 'samu'; 'Evelin', 'evelin'};
end
itt = fileparts(mfilename('fullpath'));
csvf = fullfile(itt, 'parameterek.csv');
P = kalib_tabla(csvf);

nevterkep = { ...
    'Átlagos tőkehányad', 'zeta_atlag'
    'A KKV-k és a nagyvállalatok exportár-rugalmasságának aránya', 'mux_arany'
    'Az euró kereskedelemnövelő hatása', 'tau_euro'
    'A kereskedelem költségrugalmassága', 'theta_ker'
    'Az euróövezet részesedése az exportban', 'ea_exp'
    'Az euróövezet részesedése a köztes importban', 'ea_imp'
    'Az euróövezet részesedése a végső importban', 'ea_fin'
    'Az adósságrés felezési ideje', 'felezes_H'
    'A devizaadósság külföldi tulajdonú hányada', 'thx_fx'
    'A szuverén felár eltérése a belépés előtt', 'sov12'
    'A szuverén felár tartós eltérése', 'sov16'
    'A várt pálya hitelessége a Tanács döntése előtt', 'hiteles'
    'A bejelentés negyedéve', 't_bej'
    'Az ERM II-be lépés negyedéve', 't_erm'
    'A Tanács döntésének negyedéve', 't_tan'
    'A belépés negyedéve', 't_bel'};

C = readcell(xlsx, 'Sheet', 'Szabad paraméterek');
fej = string(C(1, :));
naplo = strings(0, 1);
kodok = strings(size(C, 1) - 1, 1);
for r = 2:size(C, 1)
    nev = strtrim(string(C{r, 1})); kn = strtrim(string(C{r, 3}));
    if any(P.kod == kn)
        kodok(r - 1) = kn;
    else
        i = find(strcmp(nevterkep(:, 1), nev), 1);
        assert(~isempty(i), 'kalib_excel_import: nem parosithato Excel-sor %d (%s / %s)', r, nev, kn);
        kodok(r - 1) = nevterkep{i, 2};
    end
end
hianyzik = setdiff(P.kod, kodok);
if ~isempty(hianyzik)
    naplo(end+1) = "A parameterek.csv-ben van, az Excelben nincs: " + strjoin(hianyzik, ', ');
end

for o = 1:size(oszlopok, 1)
    j = find(fej == oszlopok{o, 1}, 1);
    assert(~isempty(j), 'kalib_excel_import: nincs "%s" oszlop az Excelben', oszlopok{o, 1});
    cel = string(oszlopok{o, 2});
    if ~ismember(cel, string(P.Properties.VariableNames))
        % uj szemely/valtozat: az "elfogadott" ele szurjuk be
        P.(cel) = repmat("", height(P), 1);
        P = movevars(P, cel, 'Before', 'elfogadott');
    end
    P.(cel)(:) = "";
    nj = 0; nk = 0;
    for r = 2:size(C, 1)
        x = C{r, j};
        if isempty(x) || (isnumeric(x) && isnan(x)) || ismissing(string(x)), continue; end
        if ~isnumeric(x), x = str2double(strrep(string(x), ',', '.')); end
        assert(isfinite(x), 'kalib_excel_import: nem szam az Excel %d. soraban (%s)', r, oszlopok{o, 1});
        i = find(P.kod == kodok(r - 1));
        v = kalib_ertek(P.v184(i));
        k = find(arrayfun(@(d) abs(x - round(x, d)) < 1e-12, 0:10), 1) - 1;   % a javaslat tizedeseinek szama
        if abs(round(v, k) - x) < 1e-12
            if x ~= v
                naplo(end+1) = sprintf('%s: %s = %.6g ~ v184 %.6g (kerekites, nem javaslat)', cel, P.kod(i), x, v); %#ok<AGROW>
            end
            nk = nk + 1;
        else
            P.(cel)(i) = string(sprintf('%.15g', x));
            nj = nj + 1;
        end
    end
    naplo(end+1) = sprintf('%s <- Excel "%s": %d javaslat, %d ertek egyezik a v184-gyel', cel, oszlopok{o, 1}, nj, nk); %#ok<AGROW>
end
writetable(P, csvf, 'Delimiter', ';', 'FileType', 'text', 'Encoding', 'UTF-8', 'QuoteStrings', 'none');
fprintf('%s\n', naplo);
end
