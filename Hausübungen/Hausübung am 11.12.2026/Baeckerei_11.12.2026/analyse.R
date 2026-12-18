library(tidyverse)

# CSV hat Semikolon als Trennzeichen und Beistrich als Dezimalzeichen -> read.csv2
teiglinge <- read.csv2("teiglinge.csv", na.strings = c("", "NA"))

# Spalte is_ok ergänzen: 78,5 g bis 81,5 g (inklusive) = in_Toleranz,
# alles andere = ausserhalb, fehlendes Gewicht = NA
teiglinge <- teiglinge %>%
  mutate(is_ok = case_when(
    is.na(gewicht_g)                                   ~ NA_character_,
    gewicht_g >= 78.5 & gewicht_g <= 81.5              ~ "in_Toleranz",
    TRUE                                               ~ "ausserhalb"
  ))

# Tabelle mit der neuen Spalte wieder im selben Format speichern
write.csv2(teiglinge, "teiglinge.csv", row.names = FALSE, na = "NA", quote = FALSE)

# Kontrolle
table(teiglinge$is_ok, useNA = "ifany")
head(teiglinge)

kreuztabelle <- table(teiglinge$linie, teiglinge$is_ok)
test_ergebnis <- chisq.test(kreuztabelle)
test_ergebnis
