# Praxistest PMM — 5AHWIT — 9. Dezember 2026

**Dauer:** 80 Minuten · **Punkte:** 40

| Aufgabe | Inhalt | Punkte | Zeit (Richtwert) |
|---|---|---:|---:|
| 1 | Bäckerei in R | 8 | 15 min |
| 2 | Bäckerei in Excel von Hand rechnen | 12 | 20 min |
| 3 | Zusammenhang von X², df und p-Wert | 8 | 15 min |
| 4 | Studierendendaten ausführen und interpretieren | 12 | 25 min |

## Hilfsmittel

Erlaubt sind die Lesson KM7-02 und deine eigenen Unterlagen aus dem
Unterricht. Zusammenarbeit ist nicht erlaubt. Chatbots und andere
KI-Werkzeuge sind nicht erlaubt.

Die Lesson liegt als Datei im Arbeitslaufwerk: Öffne
`lektion-km7-02/lesson.html` im Windows-Explorer mit einem Doppelklick,
dann öffnet sie sich im Browser. In VS Code wird die Datei nur als Quelltext
angezeigt. Die Links auf andere Lektionen funktionieren in dieser Kopie nicht.

## Wo du arbeitest

Nach der Anmeldung bei Net.FX liegen die Angabedateien im Arbeitslaufwerk
(`Z:`). Du arbeitest direkt dort und kopierst nichts auf den lokalen
Rechner. Alles, was du erstellst oder änderst, speicherst du im
Arbeitslaufwerk. Am Ende gibst du den Test über den Net.FX-Client mit
„Test-Lösung abgeben" ab. Dort liegen dann:

- dein RStudio-Projekt (die `.Rproj`-Datei) und das Skript `analyse.R`,
- die ausgefüllte Datei `baeckerei.xlsx`,
- dieses `README.md` mit deinen Antworten im Abschnitt „Deine Antworten".

Die Dateien `daten/`, `studierende.R` und der Ordner `lektion-km7-02/`
bleiben, wie sie sind.

---

## Aufgabe 1 — Teiglinge in der Bäckerei (8 Punkte)

Eine Bäckerei wiegt Teiglinge für Semmeln ab. Sollgewicht **80 g**, Toleranz
**± 1,5 g**. Ein Teigling ist in Ordnung, wenn er zwischen 78,5 g und 81,5 g
wiegt. Die Datei `daten/teiglinge.csv` enthält 400 Wägungen von vier
Backlinien (`L1` bis `L4`). Bei acht Teiglingen wurde das Gewicht nicht
notiert.

1. **Projekt anlegen (2 P).** Lege in diesem Ordner ein RStudio-Projekt an und
   darin das Skript `analyse.R`.
2. **Einlesen (2 P).** Lies `daten/teiglinge.csv` in R ein. Die Datei hat ein
   anderes Trennzeichen und ein anderes Dezimalzeichen als die Datei aus dem
   Unterricht. Kontrolliere die ersten Gewichte in R gegen die Datei: R kann
   Zahlen ohne Fehlermeldung falsch lesen.
3. **Spalte `is_ok` (2 P).** Erstelle eine neue Spalte mit dem Namen
   **`is_ok`**. Sie bekommt den Wert `"in_Toleranz"` oder `"ausserhalb"`.
   Teiglinge ohne Gewicht bekommen `NA`.
4. **Kreuztabelle und Test (2 P).** Erstelle die Kreuztabelle Backlinie ×
   `is_ok` und führe darauf den Chi-Quadrat-Test aus.

Lass dir die Kreuztabelle und das Testergebnis in der Konsole anzeigen. Du
brauchst beide in Aufgabe 2.

## Aufgabe 2 — Dieselbe Auswertung in Excel (12 Punkte)

Öffne `baeckerei.xlsx` direkt aus dem Arbeitslaufwerk und speichere es an Ort und
Stelle, ohne neuen Namen. Zeigt Excel „Geschützte Ansicht", klicke zuerst auf
„Bearbeiten aktivieren". Alle grauen Zellen füllst du aus. Rechne nur mit den Grundrechenarten (`+`, `-`, `*`, `/`,
`^` für Quadrat) und Zellbezügen. Die einzige fertig vorgegebene Formel ist
die für den p-Wert.

| Schritt | Zellen | Was du einträgst | Punkte |
|---|---|---|---:|
| 1 Beobachtet | B5 bis C8 | die acht Häufigkeiten aus deiner R-Kreuztabelle | |
| 1 Summen | D5 bis D9, B9, C9 | Zeilensummen, Spaltensummen, Gesamtzahl | 2 |
| 2 Erwartet | B13 bis C16 | Zeilensumme × Spaltensumme ÷ Gesamtzahl | 3 |
| 3 Abweichung | B20 bis C23 | beobachtet − erwartet (Reihenfolge zählt, Vorzeichen behalten; zum Beispiel L1 „ausserhalb": 6 − 9,75 = −3,75) | 1 |
| 4 Zellbeitrag | B27 bis C30 | Abweichung² ÷ erwartet | 2 |
| X² | B32 | Summe aller acht Zellbeiträge | 2 |
| df | B33 | (Zeilen − 1) · (Spalten − 1) | 1 |
| p-Wert | B34 | `=CHIVERT(B32;B33)` | 1 |

Die Zeilen 5, 13, 20 und 27 gehören zu Linie L1, die Zeilen 8, 16, 23 und 30 zu
L4. Spalte B ist immer „ausserhalb", Spalte C immer „in_Toleranz".

Vergleiche am Ende X² und p-Wert in Excel mit deiner R-Ausgabe. Sie müssen
übereinstimmen. Falls die Formel `CHIVERT` auf deinem Rechner nicht
funktioniert, versuche `=CHISQ.VERT.RECHTS(B32;B33)` und sonst die Tabelle in
Aufgabe 3.

## Aufgabe 3 — Wie X², df und p-Wert zusammenhängen (8 Punkte)

### Lies zuerst: Was die Werte bedeuten

- **Beobachtet und erwartet:** *Beobachtet* ist die Zahl, die in der Kreuztabelle
  steht. *Erwartet* ist die Zahl, die in der Zelle stünde, wenn Zeile und
  Spalte nichts miteinander zu tun hätten (Nullhypothese, H₀). Man erhält sie
  aus Zeilensumme × Spaltensumme ÷ Gesamtzahl.
- **X² (Chi-Quadrat):** eine Maßzahl dafür, wie weit beobachtet und erwartet
  in allen Zellen auseinanderliegen. Pro Zelle rechnet man
  (beobachtet − erwartet)² ÷ erwartet, dann addiert man alles. X² ist nie
  negativ; je größer, desto weiter weg von H₀. X² wird aber auch größer, wenn
  mehr Fälle dazukommen oder die Tabelle mehr Zellen hat. Aus X² allein kann
  man deshalb noch nichts schließen.
- **df (Freiheitsgrade):** df = (Zeilen − 1) · (Spalten − 1). Die Zahl sagt, wie
  viele Zellen man frei wählen kann, nachdem alle Summen feststehen. Sie legt
  fest, an welchem Maßstab X² gemessen wird, damit Tabellen unterschiedlicher
  Größe vergleichbar sind. Bei gleichem X² gehört zu einem größeren df ein
  anderer p-Wert.
- **p-Wert:** Wahrscheinlichkeit, dass eine Tabelle *ohne* Zusammenhang (H₀ gilt)
  rein zufällig ein X² ergibt, das mindestens so groß ist wie das berechnete.
  Der p-Wert entsteht also immer aus zwei Zahlen zusammen: X² **und** df. Ein
  kleiner p-Wert (kleiner als 0,05) heißt: Ein so großes X² ist unter H₀
  unwahrscheinlich, H₀ wird verworfen. Ein großer p-Wert heißt: Das X² passt
  zu H₀, es gibt keinen Beleg für einen Zusammenhang.

**Grenzwerte der Chi-Quadrat-Verteilung:** Liegt das berechnete X² über dem
Grenzwert, dann ist der p-Wert kleiner als die Zahl in der Spaltenüberschrift.

| df | X² ab hier: p < 0,05 | p < 0,01 | p < 0,001 |
|---:|---:|---:|---:|
| 1 | 3,84 | 6,63 | 10,83 |
| 2 | 5,99 | 9,21 | 13,82 |
| 3 | 7,81 | 11,34 | 16,27 |
| 4 | 9,49 | 13,28 | 18,47 |
| 5 | 11,07 | 15,09 | 20,52 |
| 6 | 12,59 | 16,81 | 22,46 |
| 7 | 14,07 | 18,48 | 24,32 |
| 8 | 15,51 | 20,09 | 26,12 |
| 9 | 16,92 | 21,67 | 27,88 |
| 10 | 18,31 | 23,21 | 29,59 |

### Dann: zwei Versuche und vier Fragen

**Versuch 1 (gleiche Kreuztabelle, anderes df).** Trage in B36 und B37 die
Formel für den p-Wert ein, einmal mit df = 1 und einmal mit df = 6:

- B36: `=CHIVERT(B32;1)`
- B37: `=CHIVERT(B32;6)`

**Versuch 2 (andere Fallzahl).** Ändere die acht beobachteten Häufigkeiten in
B5 bis C8 vorübergehend auf das Doppelte und sieh dir X² in B32 an. Mache die
Änderung danach mit „Rückgängig" wieder weg.

Beantworte die Fragen 3a bis 3d in „Deine Antworten" (je 2 Punkte).

## Aufgabe 4 — Studierende in Österreich (12 Punkte)

Die Datei `daten/studierende.csv` enthält, wie viele Personen in Österreich im
Jahr 2023 nach Fachrichtung, Abschluss und Geschlecht studiert haben (Quelle:
Eurostat). Das Skript `studierende.R` wertet sie vollständig aus. Du musst
keinen Code schreiben, sondern die Ausgaben lesen und deuten.

1. **Ausführen (2 P).** Öffne `studierende.R` in RStudio und klicke auf
   „Source" (oben rechts). Die Konsole zeigt vier Abschnitte: Kreuztabelle,
   Chi-Quadrat-Test, Frauenanteil in Prozent, Abweichungen (residuen).
2. **Interpretieren (10 P).** Beantworte die Fragen 4a bis 4d in „Deine
   Antworten". Schreibe in ganzen Sätzen und nenne bei jeder Antwort die
   Zahlen aus der Konsole, auf die du dich stützt.

Die Ausgabe „Abweichungen (residuen)" zeigt für jede Zelle, wie stark sie vom
erwarteten Wert abweicht — berechnet als (beobachtet − erwartet) geteilt durch
die Wurzel des erwarteten Werts, damit große und kleine Zellen vergleichbar
sind. Null heißt: beobachtet und erwartet sind gleich.
Positive Werte: Es werden mehr Studierende beobachtet als erwartet. Negative
Werte: weniger. Die Zeilen 1 bis 10 gehören zu den zehn Fachrichtungen in der
Reihenfolge der Kreuztabelle.

---

## Deine Antworten

### Aufgabe 3

**3a** (2 P) Notiere den p-Wert aus Aufgabe 2 (df = 3) und die p-Werte aus
Versuch 1 (df = 1 und df = 6). Erkläre, warum sich der p-Wert ändert, obwohl X²
gleich bleibt.

```text
Der p-Wert aus Aufgabe 2 (df = 3) beträgt 0,00397 (X² = 13,33). In Versuch 1 ergibt sich bei gleichem X² = 13,33 für df = 1 ein p-Wert von 0,000261 und für df = 6 ein p-Wert von 0,03807. Der p-Wert ändert sich, obwohl X² gleich bleibt, weil die Freiheitsgrade festlegen, an welcher Chi-Quadrat-Verteilung X² gemessen wird. Bei mehr Freiheitsgraden ist dieselbe X²-Abweichung unter H0 wahrscheinlicher (die Verteilung ist weiter gestreut), deshalb wird der p-Wert bei gleichem X² größer. Bei df = 1 ist der p-Wert am kleinsten, bei df = 6 am größten (alle drei liegen hier unter 0,05).
```

**3b** (2 P) Was zeigt Versuch 2? Nenne X² bei den verdoppelten Zahlen und
erkläre, ob die Backlinien dadurch unterschiedlichere Ergebnisse liefern als
vorher.

```text
Bei den verdoppelten Zahlen steigt X² von 13,33 auf 26,66, also genau auf das Doppelte. Die Backlinien liefern dadurch keine unterschiedlicheren Ergebnisse als vorher, denn die Anteile in der Kreuztabelle bleiben gleich (z. B. L4 hat weiterhin den größten Anteil außerhalb der Toleranz). X² wird größer, weil die Fallzahl doppelt so groß ist: Jeder Zellbeitrag (beobachtet - erwartet)²/erwartet verdoppelt sich, wenn beobachtet und erwartet beide verdoppelt werden. Versuch 2 zeigt damit, dass X² von der Stichprobengröße abhängt und nicht nur von der Stärke des Unterschieds.
```

**3c** (2 P) Denke dir eine zweite Bäckerei mit derselben Kreuztabelle der
Größe nach (4 Zeilen, 2 Spalten), aber X² = 2,1. Lies mit der Tabelle ab,
ob der p-Wert über oder unter 0,05 liegt. Wie lautet die Entscheidung über H₀,
und was bedeutet sie für die vier Linien dieser Bäckerei, was nicht?

```text
Für X² = 2,1 bei df = 3 liegt der Wert unter dem Grenzwert 7,81 der Tabelle (p < 0,05 ab 7,81). Der p-Wert ist daher größer als 0,05 (ca. 0,552). Die Entscheidung lautet: H0 wird beibehalten (nicht verworfen). Das bedeutet: Es gibt keinen Beleg dafür, dass die vier Linien dieser Bäckerei unterschiedlich gute Ergebnisse liefern; die beobachteten Unterschiede könnten auch zufällig entstanden sein. Es bedeutet aber nicht, dass bewiesen ist, dass alle vier Linien gleich gut sind.
```

**3d** (2 P) In der Bäckerei gehen rund 392 Teiglinge in den Test ein, bei den
Studierenden sind es rund 362 000. X² ist dort etwa 54 500, hier etwa 13. Heißt
das, der Zusammenhang bei den Studierenden ist „4000-mal stärker"? Begründe mit
den beiden Gründen, die X² größer machen.

```text
Nein, das heißt nicht, dass der Zusammenhang bei den Studierenden "4000-mal stärker" ist. X² ist kein direktes Maß für die Stärke eines Zusammenhangs und zwischen unterschiedlich großen Tabellen nicht vergleichbar. Zwei Gründe machen X² größer: Erstens die Fallzahl (rund 362.000 Studierende gegenüber rund 392 Teiglingen) – wie in Versuch 2 wächst X² bei gleicher Verteilung mit der Anzahl der Beobachtungen. Zweitens die Anzahl der Zellen/Freiheitsgrade (Studierende: 10×6 Tabelle, df = 45; Bäckerei: 4×2 Tabelle, df = 3), wodurch viel mehr Zellbeiträge aufsummiert werden.
```

### Aufgabe 4

**4a** (2 P) Nenne die Fachrichtung mit dem höchsten und die mit dem
niedrigsten Frauenanteil im Bachelor, jeweils mit dem Prozentsatz.

```text
Den höchsten Frauenanteil im Bachelor hat die Fachrichtung Gesundheit und Soziales mit 76,9 % (14.398 von 18.735 Studierenden). Den niedrigsten Frauenanteil im Bachelor hat Informatik und Kommunikation mit 20,4 % (2.967 von 14.569 Studierenden).
```

**4b** (3 P) Nenne drei Zellen mit der größten Abweichung. Schreibe zu jeder:
Fachrichtung, Spalte, Abweichungswert und ob dort mehr oder weniger Studierende
beobachtet werden als erwartet.

```text
1. Informatik und Kommunikation, Bachelor männlich: Residuum +79,9. Hier werden deutlich mehr männliche Bachelor-Studierende beobachtet als erwartet.
2. Pädagogik, Bachelor weiblich: Residuum +69,4. Hier werden deutlich mehr weibliche Bachelor-Studierende beobachtet als erwartet.
3. Technik und Ingenieurwesen, Bachelor männlich: Residuum +69,4. Hier werden deutlich mehr männliche Bachelor-Studierende beobachtet als erwartet.
```

**4c** (3 P) Beschreibe in drei bis vier Sätzen das Muster: Welche
Fachrichtungen sind von Frauen oder von Männern stärker besetzt als erwartet?
Ändert sich das Muster vom Bachelor über den Master zum Doktorat?

```text
Frauen sind vor allem in Pädagogik (Bachelor 70,5 %, Master 77,4 %, Doktorat 75,4 %) sowie in Gesundheit und Soziales (Bachelor 76,9 %) und auch in Kunst und Geisteswissenschaften (Bachelor 65,7 %) sowie Sozialwissenschaften (Bachelor 64,1 %) stärker vertreten als erwartet (positive Residuen bei den weiblichen Spalten). Männer sind dagegen besonders in Informatik und Kommunikation (Frauenanteil Bachelor nur 20,4 %, Residuum Bachelor männlich +79,9) und Technik und Ingenieurwesen (Frauenanteil Bachelor 31,4 %, Residuum Bachelor männlich +69,4) deutlich überrepräsentiert. Das Grundmuster bleibt über Bachelor, Master und Doktorat weitgehend bestehen (Pädagogik durchgehend frauenstark, Informatik/Technik durchgehend männerstark), die Ausprägung ändert sich aber teilweise: In Gesundheit und Soziales sinkt der Frauenanteil vom Bachelor (76,9 %) zum Doktorat (53,7 %), während in Land- und Forstwirtschaft der Frauenanteil vom Bachelor (47,0 %) zum Master (70,8 %) und Doktorat (60,1 %) steigt.
```

**4d** (2 P) Nenne zwei mögliche Erklärungen für das Muster. Schreibe dazu
einen Satz, was der Chi-Quadrat-Test über die Ursachen *nicht* aussagt.

```text
Erste mögliche Erklärung: Schon vor dem Studium wirken Interessen, Rollenvorbilder und gesellschaftliche Erwartungen darauf, welche Fachrichtungen Frauen bzw. Männer häufiger wählen (z. B. Technik/Informatik versus Pädagogik/Gesundheit). Zweite mögliche Erklärung: Unterschiede in den wahrgenommenen Berufs- und Karrierebedingungen der Felder (z. B. Bezahlung, Vereinbarkeit, Anteil von Frauen/Männern im späteren Beruf) können die Studienwahl beeinflussen. Der Chi-Quadrat-Test sagt über die Ursachen nichts aus: Er zeigt nur, dass Fachrichtung und Geschlecht statistisch nicht unabhängig sind (ein Zusammenhang besteht), aber nicht, warum das so ist und welche Richtung oder Ursache dahintersteht.
```
