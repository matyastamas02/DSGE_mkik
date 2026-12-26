"""Egyenkénti érzékenység a szakmai értékek körül: mi történik, ha egyetlen paraméter változik.

Futtatás:  python3 erzekenyseg.py [kod ...]     (kód nélkül mind, ->  erzekenyseg.csv; kóddal csak kiírja)
A lépés +10%. Kivétel: 0,91 és 1 között az 1-től való távolság csökken 10%-kal; a bruttó ráták +0,001;
beta = 0,9925; az időpontok két negyedévvel tolódnak. Az eltérés százalékpont a szakmai változathoz képest.
"""
import csv
import os
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

from futtat import ITT, KAL, futtat, tabla

MUTATO = [f'{v}_{a}' for v in ('E', 'D', 'L', 'GDP', 'C') for a in ('35', '1620')]


def lepes(kod, x):
    if kod == 'beta':
        return 0.9925
    if kod.startswith('t_'):
        return x - 2 if kod == 't_tan' else x + 2
    if kod in ('pibar', 'gambar', 'rgbar'):
        return x + 0.001
    return 1 - (1 - x)*0.9 if 0.91 < x < 1 else x*1.1


def main():
    alap = tabla(os.path.join(KAL, 'parameterek.csv'))
    mind = {r['kod']: r['szakmai'] for r in tabla(os.path.join(ITT, 'parameterek_szakmai.csv')) if r['blokk'] != 'valtozatlan'}
    ertek = {r['kod']: float(eval(mind.get(r['kod'], r['v184']))) for r in alap}      # a CSV képletet is tartalmazhat
    kodok = sys.argv[1:] or [k for k in ertek if k != 't_bej']
    lista = [('alap', mind)] + [(k, {**mind, k: lepes(k, ertek[k])}) for k in kodok]
    with tempfile.TemporaryDirectory() as gy, ThreadPoolExecutor(os.cpu_count()) as ex:
        ered = list(ex.map(lambda a: futtat(*a, alap, gy), lista))
    sorok = [{'kod': r['valtozat'], 'alapertek': '%.6g' % ertek[r['valtozat']], 'kiserlet': '%.6g' % lepes(r['valtozat'], ertek[r['valtozat']]),
              **{m: round(r[m] - ered[0][m], 4) for m in MUTATO},
              'bk': int(r['bk_forint'] and r['bk_fix'] and r['bk_euro'])} for r in ered[1:]]
    with (sys.stdout if sys.argv[1:] else open(os.path.join(ITT, 'erzekenyseg.csv'), 'w', newline='')) as f:
        w = csv.DictWriter(f, sorok[0].keys(), delimiter=';')
        w.writeheader()
        w.writerows(sorok)


if __name__ == '__main__':
    main()
