function P = kalib_tabla(fajl)
% KALIB_TABLA  A parameterek.csv beolvasasa: minden oszlop szovegkent (string).
%   P = kalib_tabla()            -> a mappaban levo parameterek.csv
%   P = kalib_tabla(fajl)
% Oszlopok: kod; tipus (param | kieg | forgatokonyv); csoport; nev; v184; <javaslat-oszlopok...>; elfogadott; megjegyzes.
% Egy javaslat-oszlop URES cellaja azt jelenti: "nincs javaslat, marad a v184".
% A v184 oszlop tartalmazhat szamkifejezest is (pl. 1 + (1.8531 - 1)*0.3691), hogy az eredeti bitre visszajojjon.
if nargin < 1 || isempty(fajl)
    fajl = fullfile(fileparts(mfilename('fullpath')), 'parameterek.csv');
end
o = detectImportOptions(fajl, 'Delimiter', ';', 'FileType', 'text', 'Encoding', 'UTF-8', ...
    'VariableNamingRule', 'preserve');
o = setvartype(o, o.VariableNames, 'string');
o = setvaropts(o, o.VariableNames, 'FillValue', "");
P = readtable(fajl, o);
for v = string(P.Properties.VariableNames)
    P.(v) = strtrim(P.(v));
    P.(v)(ismissing(P.(v))) = "";
end
assert(numel(unique(P.kod)) == height(P), 'kalib_tabla: ismetlodo kod a parameterek.csv-ben');
assert(all(ismember(P.tipus, ["param" "kieg" "forgatokonyv"])), 'kalib_tabla: ismeretlen tipus');
end
