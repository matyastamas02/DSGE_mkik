function x = kalib_ertek(s)
% KALIB_ERTEK  Egy parameterek.csv-cella (szam vagy egyszeru szamkifejezes) kiertekelese.
% Csak szamjegyet, tizedespontot, +-*/^() jelet, e-kitevot es szokozt fogad el; mast nem ertekel ki.
s = char(strtrim(string(s)));
assert(~isempty(s), 'kalib_ertek: ures cella');
assert(~isempty(regexp(s, '^[0-9eE+\-*/^(). ]+$', 'once')), 'kalib_ertek: nem szamkifejezes: %s', s);
x = eval(s);
assert(isscalar(x) && isfinite(x), 'kalib_ertek: nem veges szam: %s', s);
end
