# analyse.R - Praxistest PMM, 9. Dezember 2026
# Aufgabe 1: Teiglinge in der Bäckerei

library(tidyverse)

# 2) Einlesen
# Die Datei verwendet ";" als Trennzeichen und "," als Dezimalzeichen.
teiglinge <- read_csv2("daten/teiglinge.csv")

# Kontrolle: erste Gewichte gegen die CSV prüfen
head(teiglinge, 10)

# 3) Spalte is_ok
# in_Toleranz: 78.5 <= gewicht_g <= 81.5
# ausserhalb: außerhalb dieses Bereichs
# NA: kein Gewicht notiert
teiglinge <- teiglinge |>
  mutate(
    is_ok = case_when(
      is.na(gewicht_g) ~ NA_character_,
      gewicht_g >= 78.5 & gewicht_g <= 81.5 ~ "in_Toleranz",
      TRUE ~ "ausserhalb"
    )
  )

# Kontrolle
count(teiglinge, is_ok)

# 4) Kreuztabelle Backlinie x is_ok und Chi-Quadrat-Test
tab <- table(teiglinge$linie, teiglinge$is_ok)
tab

test <- chisq.test(tab)
test
