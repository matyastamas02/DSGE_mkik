function specek = kalib_valtozatok(oszlop, P, blokkonkent)
% KALIB_VALTOZATOK  Egy javaslat-oszlopbol a szokasos valtozatlista: a teljes oszlop, es (ha kell)
% csoportonkent kulon, csak azokban a csoportokban, ahol az oszlop elter a v184-tol.
%   specek = kalib_valtozatok('claude_2026_12_18')
if nargin < 2 || isempty(P), P = kalib_tabla(); end
if nargin < 3, blokkonkent = true; end
oszlop = string(oszlop);
rov = regexprep(char(oszlop), '[^A-Za-z0-9]', '');
specek = struct('nev', [rov '_mind'], 'oszlop', char(oszlop), 'csoportok', [], 'kodok', [], ...
    'felulir', {cell(0, 2)}, 'leiras', char("minden javaslat: " + oszlop));
if ~blokkonkent, return; end
van = P.(oszlop) ~= "";
elt = false(height(P), 1);
for i = find(van)'
    elt(i) = kalib_ertek(P.(oszlop)(i)) ~= kalib_ertek(P.v184(i));
end
for c = unique(P.csoport(elt), 'stable')'
    kod = strjoin(P.kod(elt & P.csoport == c), ', ');
    specek(end+1) = struct('nev', char(rov + "_" + c), 'oszlop', char(oszlop), 'csoportok', c, 'kodok', [], ...
        'felulir', {cell(0, 2)}, 'leiras', char("csak " + c + " (" + kod + ")")); %#ok<AGROW>
end
end
