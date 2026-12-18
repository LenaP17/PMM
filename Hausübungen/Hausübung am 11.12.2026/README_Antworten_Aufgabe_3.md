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

---

# Deine Antworten — Aufgabe 4 (Studierende in Österreich)

*(Werte aus der Ausgabe von `studierende.R`: X² = 54 506, df = 45, p-Wert < 2,2 · 10⁻¹⁶)*

### 4a

Den **höchsten Frauenanteil im Bachelor** hat **Gesundheit und Soziales** mit **76,9 %** (14 398 Frauen, 4 337 Männer). Den **niedrigsten Frauenanteil im Bachelor** hat **Informatik und Kommunikation** mit **20,4 %** (2 967 Frauen, 11 602 Männer).

### 4b

Die drei Zellen mit der größten Abweichung (Residuum) sind alle im Bachelor und alle positiv, es wurden dort also **mehr** Studierende beobachtet als erwartet:

1. **Informatik und Kommunikation, Spalte Bachelor_männlich:** Residuum **+79,9** → deutlich **mehr** männliche Bachelor-Studierende als erwartet.
2. **Pädagogik, Spalte Bachelor_weiblich:** Residuum **+69,4** → deutlich **mehr** weibliche Bachelor-Studierende als erwartet.
3. **Technik und Ingenieurwesen, Spalte Bachelor_männlich:** Residuum **+69,4** → deutlich **mehr** männliche Bachelor-Studierende als erwartet.

*(Die größten negativen Abweichungen sind Gesundheit und Soziales, Bachelor_männlich mit −56,5 und Pädagogik, Master_männlich mit −55,3 – dort wurden also weniger beobachtet als erwartet.)*

### 4c

Über alle Abschlüsse hinweg zeigen sich klare geschlechtstypische Muster: Frauen sind vor allem in Pädagogik, Kunst und Geisteswissenschaften, Sozialwissenschaften und Gesundheit und Soziales stärker vertreten als erwartet (z. B. Bachelor Pädagogik +69,4, Gesundheit und Soziales +19,7), während Männer in Informatik und Kommunikation sowie Technik und Ingenieurwesen deutlich überrepräsentiert sind (Bachelor +79,9 bzw. +69,4; die Frauen-Residuen sind dort mit −47,2 bzw. −45,0 stark negativ). Im Master und Doktorat bleibt diese Grundrichtung erhalten, die Abweichungen werden aber meist kleiner (Informatik Bachelor_männlich 79,9 → Master 24,2 → Doktorat 9,7; Pädagogik Bachelor_weiblich 69,4 → Master 9,5 → Doktorat −22,5). Einige Fächer ändern ihr Muster: In Land- und Forstwirtschaft sind Frauen im Master (+18,9) und Doktorat (+18,3) deutlich überrepräsentiert, während Männer im Master leicht darunterliegen (−4,4); die Naturwissenschaften haben im Bachelor bei beiden Geschlechtern mehr Studierende als erwartet (+11,6 Frauen, +21,3 Männer), im Master weniger (−32,5 bzw. −18,4) und im Doktorat wieder mehr (+14,1 bzw. +26,1). Insgesamt ist das Muster also im Bachelor am stärksten ausgeprägt und schwächt sich in höheren Abschlüssen ab, verschwindet aber nicht.

### 4d

Zwei mögliche Erklärungen für das Muster sind:

1. **Geschlechterrollen und Stereotype:** Berufs- und Studienwahl werden stark von gesellschaftlichen Erwartungen geprägt – technische und Informatikberufe gelten eher als „männlich", soziale, pädagogische und Gesundheitsberufe eher als „weiblich"; Vorbilder in Familie und Schule verstärken das.
2. **Arbeitsmarkt und Lebensplanung:** Unterschiede bei Gehalt, Aufstiegsmöglichkeiten, Arbeitszeiten und Vereinbarkeit von Beruf und Familie sowie die unterschiedliche Vorbildung (z. B. HTL vs. HLW/HAK) führen dazu, dass sich Frauen und Männer für unterschiedliche Fachrichtungen entscheiden.

Was der Chi-Quadrat-Test **nicht** aussagt: Er zeigt nur, dass zwischen Fachrichtung/Abschluss und Geschlecht ein statistisch signifikanter Zusammenhang besteht (p < 2,2 · 10⁻¹⁶), er sagt aber **nichts über die Ursachen** dieses Zusammenhangs aus – ob also Stereotype, Berufswahl, Arbeitsmarktfaktoren oder etwas anderes das Muster verursachen, lässt sich daraus nicht ableiten (Korrelation ist kein Beweis für Kausalität).
