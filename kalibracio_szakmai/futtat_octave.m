% Egy valtozat futtatasa (a futtat.py hivja): mappa, a belepes negyedeve. BK: forint, rogzitett arfolyam, euro.
% Az endo_simul elso oszlopa a kezdoertek, az utolso a rogzitett vegallapot: x(1:end-1) a szimulalt negyedevek, x(end) az allandosult allapot.
warning('off', 'all');
a = argv(); cd(a{1}); tb = str2double(a{2});
if isempty(which('dynare')), addpath('/usr/lib/dynare/matlab'); end
dynare m noclearall nolog
v = {'y_E', 'E'; 'y_D', 'D'; 'y_L', 'L'; 'y', 'GDP'; 'c', 'C'};
s = '';
for i = 1:rows(v)
    x = 100*oo_.endo_simul(strcmp(M_.endo_names, v{i, 1}), 2:end);
    s = [s sprintf('"%s_35": %.10f, "%s_1620": %.10f, "%s_400": %.10f, "%s_ss": %.10f, ', v{i, 2}, mean(x(tb+8:tb+19)), ...
                 v{i, 2}, mean(x(tb+60:tb+79)), v{i, 2}, x(end-1), v{i, 2}, x(end))];
end
rezsim = [0 0; 0 1; 1 1]; bk = zeros(1, 3);
op = options_; op.noprint = 1; op.qz_criterium = 1 + 1e-6;
for r = 1:3
    o = oo_; o.exo_steady_state = zeros(M_.exo_nbr, 1);
    o.exo_steady_state(strcmp(M_.exo_names, 'uni')) = rezsim(r, 1);
    o.exo_steady_state(strcmp(M_.exo_names, 'ufx')) = rezsim(r, 2);
    o.steady_state = evaluate_steady_state(zeros(M_.endo_nbr, 1), [o.exo_steady_state; o.exo_det_steady_state], M_, op, true);
    [~, bk(r)] = check(M_, op, o);
end
printf('EREDMENY {%s"megoldva": %d, "bk_forint": %d, "bk_fix": %d, "bk_euro": %d}\n', s, oo_.deterministic_simulation.status, bk);
