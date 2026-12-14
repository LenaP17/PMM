library(tidyverse)
teiglinge <- read.csv("teiglinge.csv")
gewicht_g(iok = ifelse(gewicht_g >= 78.5 & gewicht_ g <= 81.5, "in_Toleranz"
                       "ausserhalb"))
table(gewicht_g iok, useNA = "ifany")  
kreuztabelle <- table(gewicht_g backline, gewicht_g iok)
test_ergebnis <- chisq.test(kreuztabelle)
test_ergebnis
