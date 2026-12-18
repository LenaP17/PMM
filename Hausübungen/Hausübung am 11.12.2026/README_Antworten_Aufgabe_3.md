# Deine Antworten — Aufgabe 3 (X², df und p-Wert)

*(Werte aus `baeckerei.xlsx` bzw. R: X² = 13,331, df = 3)*

### 3a

p-Wert aus Aufgabe 2 (df = 3): **0,00397** (rund 0,40 %).
Versuch 1 mit df = 1: **0,000261** (rund 0,026 %).
Versuch 1 mit df = 6: **0,0381** (rund 3,81 %).

Der p-Wert ändert sich, weil er nicht nur von X² abhängt, sondern immer aus X² **und** df entsteht. Jedes df gehört zu einer anderen Chi-Quadrat-Verteilung, also zu einem anderen Maßstab, an dem X² gemessen wird. Dieselbe Stelle X² = 13,331 liegt bei df = 1 sehr weit rechts im äußersten Rand (deshalb ein sehr kleiner p-Wert), bei df = 6 dagegen viel weniger weit draußen (deshalb ein größerer p-Wert). Obwohl X² gleich bleibt, ist die Fläche rechts davon – und damit die Wahrscheinlichkeit – bei jedem df eine andere.

### 3b

Bei den verdoppelten Häufigkeiten ist **X² = 26,662**, also genau doppelt so groß wie vorher (13,331); df bleibt 3, der p-Wert sinkt auf rund 0,0000069.

Nein, die Backlinien liefern dadurch **nicht** unterschiedlichere Ergebnisse als vorher. Die Anteile sind völlig gleich geblieben – L4 hat z. B. vorher 19 von 98 (19,4 %) und nachher 38 von 196 (wieder 19,4 %) Teiglingen außerhalb der Toleranz. Nur die Fallzahl ist doppelt so groß. Bei gleicher Verteilung wächst X² proportional zur Fallzahl. Versuch 2 zeigt daher: X² wird allein dadurch größer, dass man mehr Fälle hat, nicht weil der Zusammenhang stärker wäre. Der Unterschied ist nur statistisch besser abgesichert.

### 3c

Bei df = 3 liegt der Grenzwert für p < 0,05 bei **7,81**. X² = 2,1 ist deutlich kleiner als 7,81, also liegt der p-Wert **über 0,05** (er beträgt etwa 0,55). H₀ (Linie und Toleranzstatus hängen nicht zusammen) wird deshalb **nicht verworfen**, man behält H₀ bei.

Für die vier Linien dieser Bäckerei heißt das: Die Daten liefern **keinen Beleg** dafür, dass sich die Linien im Anteil der Teiglinge außerhalb der Toleranz unterscheiden. Es heißt aber **nicht**, dass die Linien wirklich gleich gut sind oder dass es keinen Zusammenhang gibt – ein nicht signifikanter Test ist kein Beweis für H₀, vielleicht war die Stichprobe einfach zu klein.

### 3d

Nein. X² wird aus zwei Gründen größer, die nichts mit der „Stärke" des Zusammenhangs zu tun haben:

1. **Fallzahl:** Bei gleichem Muster wächst X² proportional mit der Zahl der Fälle. Bei den Studierenden sind es rund 362 000 statt 392 Fälle, also fast 1000-mal so viele – allein dadurch wird X² um diesen Faktor größer.
2. **Zahl der Zellen:** Die Studierenden-Tabelle hat 10 Fachrichtungen × 6 Spalten = 60 Zellen (df = 59), die Bäckerei-Tabelle nur 4 × 2 = 8 Zellen (df = 3). Jede Zelle trägt einen nicht-negativen Betrag zur Summe X² bei, also ergibt mehr Zellen automatisch ein größeres X². Außerdem sind bei den großen Zahlen auch die absoluten Abweichungen viel größer, und die werden quadriert.

X² ist deshalb kein direktes Maß für die Stärke eines Zusammenhangs; „4000-mal stärker" lässt sich daraus nicht ablesen. Für einen Vergleich bräuchte man ein Effektstärkemaß wie Cramérs V (bzw. den p-Wert, der die Fallzahl berücksichtigt).


