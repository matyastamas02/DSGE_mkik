"""Tőkeáttétel (lev_j), a hiteles cégek tőkearánya (sb_j) és a zeta_j az Opten-beszámolókból, 2017-2025.

Futtatás:  python3 opten_meres.py <opten_beszamolok_2017_2025.parquet>   ->  opten_meres.csv
Minta: átlagosan legalább 10 fős cégek; L: átlagosan legalább 250 fő; E: a többi, ha az export legalább az árbevétel 50%-a; D: a maradék.
Az egyszerűsített beszámoló (a D cég-évek 82%-a) nem részletezi a hiteleket; ezeket méret és hosszú lejáratú
kötelezettség szerint hasonló, teljes beszámolót adó cégekből becsüljük.
"""
import os
import sys

import numpy as np
import pandas as pd

HITEL = ['Hosszú lejáratra kapott kölcsönök', 'Átváltoztatható kötvények', 'Tartozások kötvénykibocsátásból',
         'Beruházási és fejlesztési hitelek', 'Egyéb hosszú lejáratú hitelek', 'Rövid lejáratú kölcsönök', 'Rövid lejáratú hitelek']
KAPCSOLT = ['Tartós kötelezettségek kapcsolt vállalkozással szemben', 'Rövid lej. köt. kapcsolt vállalkozással szemben',
            'Hátrasorolt köt. kapcsolt vállalkozással szemben']
MAS = {'Adószám': 'id', 'ESZKÖZÖK ÖSSZESEN': 'eszkoz', 'Saját tőke': 'st', 'Kötelezettségek': 'kot',
       'HOSSZÚ LEJÁRATÚ KÖTELEZETTSÉGEK': 'hosszu', 'TÁRGYI ESZKÖZÖK': 'targyi', 'IMMATERIÁLIS JAVAK': 'immat',
       'Exportértékesítés nettó árbevétele': 'export', 'Értékesítés nettó árbevétele': 'arb', 'Létszám (fő)': 'fo',
       'Értékcsökkenési leírás': 'ecs', 'ÜZEMI /ÜZLETI/ TEVÉKENYSÉG EREDMÉNYE': 'uzemi'}
HATAR = [0, 5e4, 1e5, 2e5, 5e5, 1e6, 2e6, 5e6, 1e7, np.inf]     # mérlegfőösszeg, ezer Ft

d = pd.read_parquet(sys.argv[1], columns=HITEL + KAPCSOLT + list(MAS)).rename(columns=MAS)
fo = d.groupby('id').fo.transform('mean')
d = d[(fo >= 10) & (d.arb > 0)].assign(fo_atl=fo)
d['tipus'] = np.where(d.fo_atl >= 250, 'L', np.where(d.export / d.arb >= .5, 'E', 'D'))
d['teljes'] = d[HITEL[0]].notna()
d['hitel'] = d[HITEL].sum(axis=1)
d['kapcsolt'] = d[KAPCSOLT].sum(axis=1)
d['toke'] = d.targyi + d.immat
zeta = d.groupby('tipus')[['uzemi', 'ecs', 'arb']].sum()
d = d[d.st > 0]
d['cella'] = pd.cut(d.eszkoz, HATAR, labels=False, include_lowest=True).astype(str) + (d.hosszu > 0).astype(str)


def arany(x, adossag):
    """1 + adósság / saját tőke, és az eladósodott cégek része a tárgyi eszközökből és immateriális javakból."""
    return 1 + adossag.sum() / x.st.sum(), x.toke[adossag > 0].sum() / x.toke.sum()


sorok = []
for t in 'EDL':
    a, s = d[(d.tipus == t) & d.teljes], d[(d.tipus == t) & ~d.teljes]
    lev, sb = arany(a, a.hitel)
    lev_k, sb_k = arany(a, a.hitel + a.kapcsolt)
    ad, tk = a.hitel.sum(), a.toke[a.hitel > 0].sum()
    also = tk / (a.toke.sum() + s.toke.sum())
    for c, x in s.groupby('cella'):
        q = a[a.cella == c]
        if len(q) < 30:                                          # vékony cella: csak a hosszú kötelezettség szerint
            q = a[a.cella.str.endswith('True') == c.endswith('True')]
        ad += q.hitel.sum() / q.kot.sum() * x.kot.sum()
        tk += q.toke[q.hitel > 0].sum() / q.toke.sum() * x.toke.sum()
    sorok.append(dict(tipus=t, cegev=len(a) + len(s), teljes_beszamolo=len(a) / (len(a) + len(s)),
                      lev_teljes=lev, lev_mind=1 + ad / (a.st.sum() + s.st.sum()), lev_kapcsolttal=lev_k,
                      sb_teljes=sb, sb_mind=tk / (a.toke.sum() + s.toke.sum()), sb_also_korlat=also, sb_kapcsolttal=sb_k,
                      zeta=(zeta.uzemi[t] + zeta.ecs[t]) / zeta.arb[t]))
ki = pd.DataFrame(sorok).round(4)
ki.to_csv(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'opten_meres.csv'), sep=';', index=False)
print(ki.T)
