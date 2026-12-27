"""A szakmai kalibráció hatása Samu v184 modelljében, blokkonként, együtt és a sávok szélein.

Csak olvassa a src/modell/0_vegleges_v184/kalibracio fájljait, nem írja őket. Octave + Dynare kell hozzá.
Futtatás:  python3 futtat.py            ->  hatas.csv
Az ablakok: _35 a belépés utáni 3-5. év, _1620 a belépés utáni 16-20. év, _400 a 400. negyedév, _ss az állandósult állapot (%).
A v184 és a csak_* változat az eredeti képletekkel fut, a szakmai_mind és a sávok a javított importsúlyokkal (importsuly_javitas).
"""
import csv, json, os, re, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor

ITT = os.path.dirname(os.path.abspath(__file__))
KAL = os.path.join(ITT, '..', 'src', 'modell', '0_vegleges_v184', 'kalibracio')


def tabla(ut):
    with open(ut, encoding='utf-8-sig') as f:
        return list(csv.DictReader(f, delimiter=';'))


def szam(x):
    return '%.17g' % x


def forgatokonyv(ut, e):
    """A kalib_general.m iras_forgatokonyv_ függvényének megfelelője."""
    s12, s16, h = e['sov12'], e['sov16'], e['hiteles']
    te, tt, tb = int(e['t_erm']), int(e['t_tan']), int(e['t_bel'])
    ts = tb + 3

    def sov(t):
        return s12*t/(tb-1) if t <= tb-1 else s12 + (t-(tb-1))/4*(s16-s12)

    def blokk(t0, fej, h, rezsim):
        s = f'shocks{fej};\n'
        if rezsim:
            for nev, vege in (('uni', tb-1), ('ufx', tt-1), ('ucr', tb-1)):
                if t0 <= vege:
                    s += f'var {nev}; periods {t0}:{vege}; values 0;\n'
        t = range(t0, ts+1)
        s += 'var sov;\nperiods ' + ' '.join(map(str, t)) + ';\nvalues ' + ' '.join(f'({szam(h*sov(i))})' for i in t) + ';\n'
        if rezsim and t0 <= tb-1:
            s += f'var eurm; periods {t0}:{tb-1}; values 0;\n'
        return s + 'end;\n'

    def veg(t, h):
        return f'endval(learnt_in={t});\nsov={szam(s16*h)}; uni=1; ufx=1; eurm={szam(h)};\nucr={szam(h)};\nend;\n'

    nulla = 'tax_pause=0; eps_revenue=0; eps_ftrans=0; debt_target=0;\nend;\n'
    # Szigorú tűrés: a Dynare alapértéke (6e-6) a végállapotban akár 0,03 százalékpontos hibát is átenged.
    o = ''.join(f'options_.{x} = 1e-12;\n' for x in ('solve_tolf', 'simul.steady_tolf', 'dynatol.f'))
    o += 'initval;\nzd=1;\nsov=0; uni=0; ufx=0;\nucr=0;\neurm=0; ' + nulla
    o += f'endval;\nzd=0;\nsov={szam(s16*h)}; uni=1; ufx=1;\nucr={szam(h)};\neurm={szam(h)}; ' + nulla + 'steady;\n'
    o += blokk(1, '', h, True) + blokk(te, f'(learnt_in={te})', h, True) + veg(te, h)
    o += blokk(tt, f'(learnt_in={tt})', 1, True) + veg(tt, 1) + blokk(tb, f'(learnt_in={tb})', 1, False) + veg(tb, 1)
    with open(ut, 'w') as f:
        f.write(o)


def importsuly_javitas(mod):
    """A köztes import típussúlyai (shm_j): om_j*(1-zeta_j)*(1-aa_j) arányában.

    Az eredeti képletből hiányzik az (1-zeta_j), pedig a típus importköltsége (1-zeta_j)*(1-aa_j), és a ka_ss is ezzel számol.
    Csak a futtatáshoz készített másolatot módosítja, a repó .mod fájljait nem.
    """
    nevezo = ' + '.join(f'om_{j}*(1-zeta_{j})*(1-aa_{j})' for j in 'EDL')
    for j in 'EDL':
        mod, n = re.subn(rf'^shm_{j} = [^;]*;', f'shm_{j} = om_{j}*(1-zeta_{j})*(1-aa_{j})/({nevezo});', mod, flags=re.M)
        if n != 1:
            raise ValueError(f'shm_{j}: {n} találat a .mod fájlban')
    return mod


def futtat(nev, felulir, alap, gyoker, javitva=True):
    d = os.path.join(gyoker, nev)
    os.makedirs(d)
    v = {r['kod']: str(felulir.get(r['kod'], r['v184'])) for r in alap}
    with open(os.path.join(KAL, 'jv_dsge_kalib.mod'), encoding='utf-8') as f:
        mod = f.read()
    with open(os.path.join(d, 'm.mod'), 'w', encoding='utf-8') as f:
        f.write(importsuly_javitas(mod) if javitva else mod)
    with open(os.path.join(d, 'parameterek.inc'), 'w') as f:
        f.writelines(f"{r['kod']} = {v[r['kod']]};\n" for r in alap if r['tipus'] != 'forgatokonyv')
    forgatokonyv(os.path.join(d, 'forgatokonyv.inc'), {r['kod']: float(v[r['kod']]) for r in alap if r['tipus'] == 'forgatokonyv'})
    p = subprocess.run(['octave-cli', '-q', os.path.join(ITT, 'futtat_octave.m'), d, v['t_bel']], capture_output=True, text=True)
    sor = [x for x in p.stdout.splitlines() if x.startswith('EREDMENY ')]
    if not sor:
        raise RuntimeError(f'{nev} nem futott le:\n{p.stdout[-800:]}{p.stderr[-800:]}')
    return {'valtozat': nev, **json.loads(sor[0][9:])}


def main():
    alap = tabla(os.path.join(KAL, 'parameterek.csv'))
    blokkok = {}
    for r in tabla(os.path.join(ITT, 'parameterek_szakmai.csv')):
        if r['blokk'] != 'valtozatlan':
            blokkok.setdefault(r['blokk'], {})[r['kod']] = r['szakmai']
    mind = {k: x for b in blokkok.values() for k, x in b.items()}
    savok = {}
    for r in tabla(os.path.join(ITT, 'savok.csv')):
        savok.setdefault(r['valtozat'], {})[r['kod']] = r['ertek']
    lista = [('v184', {}, False)] + [('csak_' + b, x, False) for b, x in blokkok.items()]
    lista += [('csak_importsuly_javitas', {}, True), ('szakmai_mind', mind, True)]
    lista += [('sav_' + n, {**mind, **x}, True) for n, x in savok.items()]
    with tempfile.TemporaryDirectory() as gy, ThreadPoolExecutor(os.cpu_count()) as ex:
        ered = list(ex.map(lambda a: futtat(a[0], a[1], alap, gy, a[2]), lista))
    with open(os.path.join(ITT, 'hatas.csv'), 'w', newline='') as f:
        w = csv.DictWriter(f, ered[0].keys(), delimiter=';')
        w.writeheader()
        w.writerows({k: round(x, 4) if isinstance(x, float) else x for k, x in r.items()} for r in ered)


if __name__ == '__main__':
    main()
