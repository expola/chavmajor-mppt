"""Verificação estática independente da equação PV.m, na temperatura de referência."""
from math import log1p
from pathlib import Path
import re

src = Path(__file__).resolve().parent.parent / 'matlab'
param = (src / 'Vars_PV.m').read_text(encoding='latin1')
main = (src / 'Main_Prog.m').read_text(encoding='latin1')
def constant(name):
    match = re.search(r'^' + name + r'\s*=\s*([\d.+eE-]+);', param, re.MULTILINE)
    return float(match[1])

assert len(re.findall(r'^(?:T|Tr)\s*=\s*273\s*\+\s*25;', param, re.MULTILINE)) == 2
temp = 298
scale = constant('Nps') * constant('A') * constant('k') * temp / constant('q')
isat = constant('Ior')  # T = Tr
for g, reference in re.findall(r'Ga\s*=\s*(\d+);\s*PP_max\s*=\s*(\d+);', main):
    iph = constant('Npp') * constant('Isc') * float(g) / 100
    # No ramo gerador, V(I) >= 0 e 0 <= I <= iph. Encontrar d(I*V)/dI = 0.
    def voltage(i):
        return scale * log1p((iph-i)/isat)
    low, high = 0., iph
    for _ in range(80):
        current = (low+high)/2
        slope = voltage(current) - current*scale/(isat+iph-current)
        if slope > 0:
            low = current
        else:
            high = current
    current = (low+high)/2
    print(f'Ga={g} | I={current:.4f} A | V={voltage(current):.4f} V | pico={current*voltage(current):.3f} W | ref={reference} W')
