// Az index.html beépített megoldóját veti össze a v184 Dynare-eredményeivel. Futtatás: node src/app_web/ellenorzes.js
const fs = require('fs'), path = require('path');
const csv = f => fs.readFileSync(path.join(__dirname, '..', 'modell', '0_vegleges_v184', 'eredeti', 'ellenorzes', f), 'utf8').trim().split(/\r?\n/);
const motor = fs.readFileSync(path.join(__dirname, 'index.html'), 'utf8').match(/<script id="motor">([\s\S]*?)<\/script>/)[1];
const { PARAM, futtat, ablak, atlag } = new Function(motor + ';return { PARAM, futtat, ablak, atlag };')();
const v184 = Object.fromEntries(PARAM.map(p => [p[0], p[3]]));
let hiba = 0;
const jelent = (nev, elt, tur) => { const jo = elt < tur; if (!jo) hiba++; console.log(`${jo ? 'OK  ' : 'HIBA'} ${nev}: legnagyobb eltérés ${elt.toExponential(1)}`); };

// 1. A teljes 400 negyedéves pályák
const fej = csv('kozponti_palyak.csv')[0].split(','), alap = futtat(v184);
let m = 0;
csv('kozponti_palyak.csv').slice(1).forEach((s, i) => {
  const x = s.split(',');
  for (const v of ['y_E', 'y_D', 'y_L', 'y', 'c', 'ii', 'rer', 'bg']) m = Math.max(m, Math.abs(+x[fej.indexOf(v)] - alap.palya[v][i + 1]));
});
jelent('központi pályák', m, 1e-10);
if (alap.bk.includes(false)) { hiba++; console.log('HIBA a v184 stabilitási ellenőrzése'); }

// 2. Kapcsolós futások (3-5. év és 61-80. negyedév)
const sorok = [...csv('erzekenyseg.csv'), ...csv('forgatokonyv.csv')];
for (const [kezdet, e] of [
  ['B1.', { sz_debt: 1 }], ['ERM II-től, középárfolyam 5%-kal gyengébb', { t_fix: 3, conv: .05 }], ['ERM II-től, középárfolyam 5%-kal erősebb', { t_fix: 3, conv: -.05 }],
  ['rögzítés az ERM II-től', { t_fix: 3 }], ['rögzítés a belépéskor', { t_fix: 13 }], ['teljes előrelátás', { hiteles: 1 }], ['kereskedelmi hatás tau 6%', { tau_euro: .06 }],
  ['devizaprémium 0,15', { tdpr: .075 }], ['devizaprémium 1,15', { tdpr: .575 }], ['exportrugalmasság-arány 3', { mux_arany: 3 }], ['eps_ces 10', { eps_ces: 10 }]]) {
  const s = sorok.find(x => x.startsWith('"' + kezdet));
  const ref = s.slice(s.lastIndexOf('"') + 2).split(',').slice(1).map(Number), q = futtat({ ...v184, ...e }, { bk: false });
  const sajat = ['y_E', 'y_D', 'y_L', 'y'].flatMap(v => [ablak(q.palya[v], 13, 'rovid'), atlag(q.palya[v], 61, 80)]);
  jelent(kezdet, Math.max(...sajat.map((x, i) => Math.abs(x - ref[i]))), 1e-8);
}
process.exit(hiba ? 1 : 0);
