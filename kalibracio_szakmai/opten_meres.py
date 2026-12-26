"""Tőkeáttétel (lev_j), a hiteles cégek tőkearánya (sb_j), költség- és létszámsúlyok az Opten-beszámolókból, 2017-2025.

Futtatás:  python3 opten_meres.py <__opten_20260903_tisztitva0917.xlsx>   ->  opten_meres.csv     (kb. 1 perc, python-calamine kell hozzá)
Az „Alap lista” lap ágazata alapján a pénzügyi és a közigazgatási cégek kimaradnak.
Minta: átlagosan legalább 10 fős cégek; L: átlagosan legalább 250 fő; E: a többi, ha az export legalább az árbevétel 50%-a; D: a maradék.
Az egyszerűsített beszámoló (a D cég-évek 82%-a) nem részletezi a hiteleket; ezeket méret és hosszú lejáratú
kötelezettség szerint hasonló, teljes beszámolót adó cégekből becsüljük.
A lev_* és az sb_* a pozitív saját tőkéjű cég-éveken készül, a zeta, az aa, az om és a létszám a teljes mintán.
Utótagok: _teljes és _kapcsolttal, _kamatozo: csak a teljes beszámolók; _mind: az egyszerűsítettek becslésével együtt.
_kamatozo: a kapcsolt tartozásból annyi, amennyit a kapcsolt félnek fizetett kamat a többi hitel átlagkamatán indokol.
_netto: az eladott áruk beszerzési értéke és a közvetített szolgáltatás nélkül (egyszerűsített beszámolónál becsülve).
"""
import os
import sys

import numpy as np
import pandas as pd

HITEL = ['Hosszú lejáratra kapott kölcsönök', 'Átváltoztatható kötvények', 'Tartozások kötvénykibocsátásból',
         'Beruházási és fejlesztési hitelek', 'Egyéb hosszú lejáratú hitelek', 'Rövid lejáratú kölcsönök', 'Rövid lejáratú hitelek']
KAPCSOLT = ['Tartós kötelezettségek kapcsolt vállalkozással szemben', 'Rövid lej. köt. kapcsolt vállalkozással szemben',
            'Hátrasorolt köt. kapcsolt vállalkozással szemben']
MAS = {'Opten azonosító': 'id', 'ESZKÖZÖK ÖSSZESEN': 'eszkoz', 'Saját tőke': 'st', 'Kötelezettségek': 'kot',
       'HOSSZÚ LEJÁRATÚ KÖTELEZETTSÉGEK': 'hosszu', 'TÁRGYI ESZKÖZÖK': 'targyi', 'IMMATERIÁLIS JAVAK': 'immat',
       'Exportértékesítés nettó árbevétele': 'export', 'Értékesítés nettó árbevétele': 'arb', 'Létszám (fő)': 'fo',
       'Értékcsökkenési leírás': 'ecs', 'ÜZEMI /ÜZLETI/ TEVÉKENYSÉG EREDMÉNYE': 'uzemi',
       'Eladott áruk beszerzési értéke': 'elabe', 'Eladott (közvetített) szolgáltatások értéke': 'kozvetitett', 'Anyagköltség': 'anyag',
       'Anyagjellegű ráfordítások': 'anyagjellegu', 'Személyi jellegű ráfordítások': 'szemelyi',
       'Fizetendő kamatok és kamatjellegű ráfordítások': 'kamat', 'Ebből: kapcsolt vállalkozásnak adott 3': 'kamat_kapcsolt'}
HATAR = [0, 5e4, 1e5, 2e5, 5e5, 1e6, 2e6, 5e6, 1e7, np.inf]     # mérlegfőösszeg, ezer Ft

with pd.ExcelFile(sys.argv[1], engine='calamine') as f:
    ceg = f.parse('Alap lista').set_index('Opten azonosító')['Nemzetgazdasági ág szövegesen']
    d = f.parse('Beszámolók', usecols=HITEL + KAPCSOLT + list(MAS)).rename(columns=MAS)
agazat = d.id.map(ceg)
if agazat.isna().any():
    raise ValueError('van beszámoló ágazat nélküli céggel')
d = d[~agazat.str.contains('PÉNZÜGYI|KÖZIGAZGATÁS')]      # szöveg szerint: a betűkódok itt nem a szokásos NACE-betűk
fo = d.groupby('id').fo.transform('mean')
d = d[(fo >= 10) & (d.arb > 0)].assign(fo_atl=fo)
d['tipus'] = np.where(d.fo_atl >= 250, 'L', np.where(d.export / d.arb >= .5, 'E', 'D'))
d['teljes'] = d[HITEL[0]].notna()
d['hitel'] = d[HITEL].sum(axis=1)
d['kapcsolt'] = d[KAPCSOLT].sum(axis=1)
d['toke'] = d.targyi + d.immat
zeta = d.groupby('tipus')[['uzemi', 'ecs', 'arb', 'fo']].sum()

# Nettó költségszerkezet: a továbbeladott áru és szolgáltatás nem termelési input. Csak ahol van költségnem szerinti bontás.
k = d[d.anyagjellegu.gt(0) & d.szemelyi.notna()].copy()
k['cella'] = (pd.cut(k.arb, [0, 1e5, 2e5, 5e5, 1e6, 3e6, 1e7, np.inf], labels=False).astype(str)
              + '_' + pd.cut(k.szemelyi / (k.szemelyi + k.anyagjellegu), [-9, .03, .06, .1, .15, .2, .3, .4, .5, .6, 9], labels=False).astype(str))
bontott = k.teljes & k.anyag.notna()
k['tovabbadott'] = (k.elabe + k.kozvetitett).where(bontott)
c = k[bontott & (k.tipus == 'D')].groupby('cella')[['tovabbadott', 'anyagjellegu']].sum()
k['tovabbadott'] = k.tovabbadott.fillna(k.cella.map(c.tovabbadott / c.anyagjellegu) * k.anyagjellegu)
if k.tovabbadott.isna().any():
    raise ValueError('van cella teljes D-beszámoló nélkül')
netto = k.groupby('tipus')[['uzemi', 'ecs', 'arb', 'szemelyi', 'anyagjellegu', 'tovabbadott']].sum()
netto['bevetel'] = netto.arb - netto.tovabbadott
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
    jo = a[a.kamat_kapcsolt.fillna(0) <= a.kamat.fillna(0)]       # néhány hibás sorban a rész nagyobb az egésznél
    kamatlab = (jo.kamat - jo.kamat_kapcsolt).sum() / jo.hitel.sum()
    lev_i = 1 + (jo.hitel.sum() + jo.kamat_kapcsolt.sum() / kamatlab) / jo.st.sum()
    sb_i = jo.toke[(jo.hitel > 0) | (jo.kamat_kapcsolt > 0)].sum() / jo.toke.sum()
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
                      lev_kamatozo=lev_i, kapcsolt_kamat_resze=jo.kamat_kapcsolt.sum() / jo.kamat.sum(),
                      sb_teljes=sb, sb_mind=tk / (a.toke.sum() + s.toke.sum()), sb_also_korlat=also, sb_kapcsolttal=sb_k, sb_kamatozo=sb_i,
                      zeta=(zeta.uzemi[t] + zeta.ecs[t]) / zeta.arb[t],
                      letszam=zeta.fo[t] / zeta.fo.sum(), tovabbadott=netto.tovabbadott[t] / netto.arb[t],
                      aa=netto.szemelyi[t] / (netto.szemelyi[t] + netto.anyagjellegu[t]),
                      aa_netto=netto.szemelyi[t] / (netto.szemelyi[t] + netto.anyagjellegu[t] - netto.tovabbadott[t]),
                      zeta_netto=(netto.uzemi[t] + netto.ecs[t]) / netto.bevetel[t], om_netto=netto.bevetel[t] / netto.bevetel.sum()))
ki = pd.DataFrame(sorok).round(4)
ki.to_csv(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'opten_meres.csv'), sep=';', index=False)
print(ki.T)
